function out = clipFlight(eph, tSeed, Xseed, tEnd, opt)
%CLIPFLIGHT Fly Europa Clipper past Mars and/or Earth in one run, never re-seeded.
%
%   out = clipFlight(eph, tSeed, Xseed, tEnd, Cr=1.0938, Planets="Mars")
%
%   The craft is propagated with propagateOrbit (Aerospace Toolbox), measured
%   from the Sun while far from a planet and from the planet inside its sphere of
%   influence (the planet's gravity field there, GMM-2B or EGM2008 degree 20).
%   Where our own track crosses the sphere's edge the state is re-centred on the
%   planet's position from the ephemeris table, and back again on the way out.
%   Burns and push-factor changes are applied once each at their epochs.
%
%   eph      struct from clipEphemeris (tables of Mars and Earth positions, JPL DE440)
%   tSeed    start epoch, TDB seconds past J2000
%   Xseed    6x1 Sun-centred J2000 state at the start [km; km/s]
%   tEnd     end epoch, TDB seconds past J2000
%
%   Name-value options:
%     Cr          push factor of the sunlight model (default 1.0938)
%     CrPieces    Kx2 [epoch, Cr]: Cr changes to this value at that epoch
%     Burns       Kx4 [epoch, dvx, dvy, dvz] velocity changes (km/s, J2000 axes)
%     Planets     "Mars", "Earth" or both: which planets get a close-up leg
%     OutTimes    1xN extra epochs to report (TDB s)
%     SoiKm       struct, sphere-of-influence radii (km) with fields Mars, Earth
%     SunStep     output step while Sun-centred, s (default 3600)
%     PlanetStep  output step inside a sphere of influence, s (default 60)
%     Without     forces to leave out in every leg (see clipModel): body names and/or "SRP"; a name
%                 that is not a force of some leg errors with clipModel:unknownForce
%
%   out.t          1xN epochs, TDB s
%   out.X          6xN Sun-centred J2000 states
%   out.enc        struct array, one per planet encounter: body, tIn, tOut (sphere
%                  crossings), t and X (planet-centred track, J2000)
%
%   Example: out = clipFlight(eph, t0, X0, t1, Cr=1.1, Planets="Earth");
arguments
    eph (1,1) struct
    tSeed (1,1) double
    Xseed (6,1) double
    tEnd (1,1) double
    opt.Cr (1,1) double = 1.0938
    opt.CrPieces (:,2) double = zeros(0,2)
    opt.Burns (:,4) double = zeros(0,4)
    opt.Planets (1,:) string = "Mars"
    opt.OutTimes (1,:) double = zeros(1,0)
    opt.SoiKm (1,1) struct = struct(Mars=627173.2638, Earth=911477.9997)
    opt.SunStep (1,1) double = 3600
    opt.PlanetStep (1,1) double = 60
    opt.Without (1,:) string = strings(1,0)
end
if tEnd <= tSeed
    error("clipFlight:badTimes", "tEnd must come after tSeed.")
end
models = containers.Map();
clipModel("Sun", opt.Cr, Without=opt.Without);               % check the names before flying (first leg is Sun-centred)
ev = buildEvents(opt, tSeed, tEnd);
userT = unique(opt.OutTimes(opt.OutTimes > tSeed & opt.OutTimes <= tEnd));
T = tSeed;  XS = Xseed;
enc = repmat(emptyEnc(), 0, 1);
t = tSeed;  Xc = Xseed;  centre = "Sun";
for p = opt.Planets
    if norm(Xseed(1:3) - planetState(eph, p, t, 1)) < opt.SoiKm.(p)
        error("clipFlight:seedInside", "The seed lies inside the %s sphere of influence.", p)
    end
end
while t < tEnd
    if centre == "Sun"
        tc = min(t + 30*86400, tEnd);                          % one Sun-centred chunk of at most 30 days
        grid = tidy([(t + opt.SunStep):opt.SunStep:tc, tc, userT(userT > t & userT <= tc)]);
        tc = grid(end);
        Y = advance("Sun", t, Xc, grid, ev, opt, models);
        kHit = Inf;  pHit = "";
        for p = opt.Planets
            d = vecnorm(Y(1:3,:) - planetState(eph, p, grid, 1));
            k = find(d < opt.SoiKm.(p), 1, "first");
            if ~isempty(k) && k < kHit
                kHit = k;  pHit = p;
            end
        end
        if isinf(kHit)
            T = [T, grid];  XS = [XS, Y];  t = tc;  Xc = Y(:,end);  %#ok<AGROW>
            continue
        end
        nT = [t, grid(1:kHit)];  nX = [Xc, Y(:,1:kHit)];       % the last two nodes bracket the crossing
        rs = opt.SoiKm.(pHit);
        f = @(tq) norm(hermPos(nT(end-1:end), nX(:,end-1:end), tq) - planetState(eph, pHit, tq, 1)) - rs;
        tx = rootIn(f, nT(end-1:end));
        Xx = advance("Sun", nT(end-1), nX(:,end-1), tx, ev, opt, models);
        keep = grid < tx;
        T = [T, grid(keep), tx];  XS = [XS, Y(:,keep), Xx];  %#ok<AGROW>
        e = emptyEnc();  e.body = pHit;  e.tIn = tx;  e.t = tx;
        e.X = Xx - planetState(eph, pHit, tx, 6);
        enc(end+1,1) = e;  %#ok<AGROW>
        centre = pHit;  t = tx;  Xc = e.X;
    else
        rs = opt.SoiKm.(centre);
        tc = min(t + 2*86400, tEnd);
        grid = tidy([(t + opt.PlanetStep):opt.PlanetStep:tc, tc, userT(userT > t & userT <= tc)]);
        tc = grid(end);
        Y = advance(centre, t, Xc, grid, ev, opt, models);
        k = find(vecnorm(Y(1:3,:)) > rs, 1, "first");
        if isempty(k)
            T = [T, grid];  XS = [XS, Y + planetState(eph, centre, grid, 6)];  %#ok<AGROW>
            enc(end).t = [enc(end).t, grid];  enc(end).X = [enc(end).X, Y];
            t = tc;  Xc = Y(:,end);
            continue
        end
        nT = [t, grid(1:k)];  nX = [Xc, Y(:,1:k)];
        f = @(tq) norm(hermPos(nT(end-1:end), nX(:,end-1:end), tq)) - rs;
        tx = rootIn(f, nT(end-1:end));
        Xx = advance(centre, nT(end-1), nX(:,end-1), tx, ev, opt, models);
        keep = grid < tx;
        Ps = planetState(eph, centre, [grid(keep), tx], 6);
        T = [T, grid(keep), tx];  XS = [XS, Y(:,keep) + Ps(:,1:end-1), Xx + Ps(:,end)];  %#ok<AGROW>
        enc(end).t = [enc(end).t, grid(keep), tx];  enc(end).X = [enc(end).X, Y(:,keep), Xx];
        enc(end).tOut = tx;
        t = tx;  Xc = Xx + Ps(:,end);  centre = "Sun";
    end
end
[T, iu] = unique(T);
out = struct(t=T, X=XS(:,iu), enc=enc);
end

function Y = advance(centre, t0, X0, grid, ev, opt, models)
%ADVANCE Propagate from (t0, X0) to the epochs in grid, applying events in (t0, grid(end)] once each.
if ~isempty(ev)
    ev = ev([ev.t] > t0 & [ev.t] <= grid(end));
end
n = numel(grid);
Y = zeros(6, n);
tNow = t0;  XNow = X0;  done = 0;
edges = [[ev.t], inf];
for k = 1:numel(edges)
    idx = find((1:n) > done & grid < edges(k));
    if ~isempty(idx)
        Yk = fly(tNow, XNow, grid(idx), modelFor(centre, crAt(opt, tNow), models, opt.Without));
        Y(:,idx) = Yk;  done = idx(end);  tNow = grid(idx(end));  XNow = Yk(:,end);
    end
    if k <= numel(ev)
        if edges(k) > tNow
            XNow = fly(tNow, XNow, edges(k), modelFor(centre, crAt(opt, tNow), models, opt.Without));
            tNow = edges(k);
        end
        if ev(k).kind == "burn"
            XNow = XNow + ev(k).v;
        end                                          % a Cr change is read by crAt at the next piece
    end
end
end

function Y = fly(tNow, XNow, tv, m)
%FLY One propagateOrbit call from state XNow at tNow to the epochs tv (km, km/s in; same out).
tv = tv(:).';
Y = zeros(6, numel(tv));
near = (tv - tNow) < 1e-3;                           % datetimes cannot resolve under a millisecond
if any(near)
    dt = tv(near) - tNow;
    Y(:,near) = [XNow(1:3) + XNow(4:6).*dt; repmat(XNow(4:6), 1, numel(dt))];
end
far = ~near;
if any(far)
    tt = [tNow, tv(far)];
    [p, v] = propagateOrbit(clipTime(tt), XNow(1:3)*1e3, XNow(4:6)*1e3, PropModel="numerical", ...
        NumericalPropagatorOptions=m.o, PhysicalProperties=m.pp);
    Z = [squeeze(p); squeeze(v)]/1e3;
    Y(:,far) = Z(:,2:end);
end
end

function m = modelFor(centre, cr, models, without)
key = sprintf("%s|%.12g|%s", centre, cr, strjoin(without, ","));
if ~isKey(models, key)
    models(key) = clipModel(centre, cr, Without=without);
end
m = models(key);
end

function cr = crAt(opt, t)
cr = opt.Cr;
for k = 1:size(opt.CrPieces, 1)
    if opt.CrPieces(k,1) <= t
        cr = opt.CrPieces(k,2);
    end
end
end

function ev = buildEvents(opt, t0, t1)
ev = struct(t={}, kind={}, v={});
for k = 1:size(opt.Burns, 1)
    ev(end+1) = struct(t=opt.Burns(k,1), kind="burn", v=[0;0;0;opt.Burns(k,2:4).']);  %#ok<AGROW>
end
for k = 1:size(opt.CrPieces, 1)
    ev(end+1) = struct(t=opt.CrPieces(k,1), kind="cr", v=zeros(6,1));  %#ok<AGROW>
end
if isempty(ev)
    return
end
ev = ev([ev.t] > t0 & [ev.t] <= t1);
[~, i] = sort([ev.t]);
ev = ev(i);
end

function S = planetState(eph, body, t, rows)
%PLANETSTATE Planet position (rows=1: 3x1) or state (rows=6) relative to the Sun from the ephemeris table.
tab = eph.(body);
S = clipHermite(tab.t, tab.X, t(:).');
if rows == 1
    S = S(1:3,:);
end
end

function g = tidy(g)
g = unique(g);
g = g([true, diff(g) > 1e-3]);
end

function tx = rootIn(f, br)
%ROOTIN Root of f on [a b]. Search on u = t - a: fzero's tolerance is relative to |x|, and t is about 8e8 s.
a = br(1);
u = fzero(@(u) f(a + u), [0, br(2) - a], optimset(TolX=1e-9));
tx = a + u;
end

function p = hermPos(tt, XX, tq)
Xq = clipHermite(tt, XX, tq);
p = Xq(1:3);
end

function e = emptyEnc()
e = struct(body="", tIn=NaN, tOut=NaN, t=zeros(1,0), X=zeros(6,0));
end
