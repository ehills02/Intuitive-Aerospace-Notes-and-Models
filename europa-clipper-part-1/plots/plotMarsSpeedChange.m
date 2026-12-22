function plotMarsSpeedChange(pc)
%PLOTMARSSPEEDCHANGE How Mars's flyby slowed Clipper around the Sun: the velocity triangle, in the plane of the bend.
%
%   plotMarsSpeedChange(pc)
%
%   pc   the patched-conic result for Mars (clipPatchedConic): VPlanet, vInVec, vOutVec and the speeds
%
arguments
    pc (1,1) struct
end
% Drawn in the plane of the bend: e1 along the incoming velocity relative to Mars, e2 across it
% (Mars's own motion out of that plane, about a third, is not drawn: lengths are projected, labels give full speeds)
e1 = pc.vInVec/norm(pc.vInVec);
nb = cross(pc.vInVec, pc.vOutVec);
e2 = cross(nb/norm(nb), e1);
V = pc.VPlanet.'*[e1 e2];
vIn = pc.vInVec.'*[e1 e2];
vOut = pc.vOutVec.'*[e1 e2];
c = vizColors();
figure(Name="plotMarsSpeedChange");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
% Turn the drawing so Mars's velocity points right and the incoming relative velocity points down: the
% triangle then lies along the page and each arrow has room for its label (a rotation changes no length)
a = atan2(V(2), V(1));
R = [cos(a) sin(a); -sin(a) cos(a)];
V = (R*V.').';
vIn = (R*vIn.').';
vOut = (R*vOut.').';
if vIn(2) > 0
    flip = [1 -1];
    V = V.*flip;  vIn = vIn.*flip;  vOut = vOut.*flip;
end
drawArrow(ax, [0 0], V, c.ref, "-");
drawArrow(ax, V, vIn, c.jpl, "-");
drawArrow(ax, V, vOut, c.jpl, "--");
drawArrow(ax, [0 0], V + vIn, c.mine, "-");
drawArrow(ax, [0 0], V + vOut, c.mine, "--");
% one label per arrow, beside its middle, in ink: Mars above its arrow, Clipper's speeds around the Sun on
% either side of their pair, Clipper's speeds relative to Mars beside the short arrows
lab = @(p, s, al, va) text(ax, p(1), p(2), s, HorizontalAlignment=al, VerticalAlignment=va, Color=c.ink);
before = V + vIn;
after = V + vOut;
[upper, lower] = deal(before, after);
[upName, upV, loName, loV] = deal("before", pc.vSunBefore, "after", pc.vSunAfter);
if after(2)/after(1) > before(2)/before(1)          % the arrow nearer Mars's gets its label above
    [upper, lower] = deal(after, before);
    [upName, upV, loName, loV] = deal("after", pc.vSunAfter, "before", pc.vSunBefore);
end
lab(V/2 + [0 0.5], sprintf("Mars: %.1f km/s", norm(pc.VPlanet)), "center", "bottom");
% the two long arrows are labelled along their length (equal axes, so the data angle is the page angle)
% the two long arrows are labelled along their length, set off from the line (equal axes: data angle = page angle)
along = @(p, off, s, va) text(ax, p(1)/2 + off(1), p(2)/2 + off(2), s, Rotation=atan2d(p(2), p(1)), ...
    HorizontalAlignment="center", VerticalAlignment=va, Color=c.ink);
nUp = [-upper(2) upper(1)]/norm(upper);           % unit normal pointing up-left of the arrow
along(upper, 0.3*nUp, sprintf("%s: %.1f km/s around the Sun", upName, upV), "bottom");
along(lower, -0.45*nUp, sprintf("%s: %.1f km/s around the Sun", loName, loV), "top");
lab(V + vIn/2 + [0.6 0], sprintf("in: %.1f relative to Mars", pc.vinfIn), "left", "middle");
lab(V + 0.35*vOut - [0.5 0], sprintf("out: %.1f", pc.vinfOut), "right", "middle");
hold(ax, "off");
axis(ax, "equal");
tips = [0 0; V; before; after];
xlim(ax, [min(tips(:, 1)) - 1, max(tips(:, 1)) + 11]);
ylim(ax, [min(tips(:, 2)) - 3, max(tips(:, 2)) + 3]);
xlabel(ax, "km/s");
ylabel(ax, "km/s");
title(ax, sprintf("Mars's flyby left Clipper %.1f km/s slower, by my calculation", -pc.dvSun));
subtitle(ax, "plane of the bend, lengths projected; labels: full speeds", Color=c.ink2);
styleAxes(ax);
theme(gcf, "light");
end

function drawArrow(ax, p, d, col, style)
%DRAWARROW A 2 px line from p along d with a filled head of fixed size (km/s) at its tip.
tip = p + d;
u = d/norm(d);
n = [-u(2) u(1)];
L = 1.1;                                        % head length, km/s
W = 0.45;                                       % head half-width, km/s
base = tip - L*u;
plot(ax, [p(1) base(1)], [p(2) base(2)], Color=col, LineWidth=2, LineStyle=style);
patch(ax, [tip(1) base(1) + W*n(1) base(1) - W*n(1)], [tip(2) base(2) + W*n(2) base(2) - W*n(2)], hex2rgb(col), EdgeColor="none");
end
