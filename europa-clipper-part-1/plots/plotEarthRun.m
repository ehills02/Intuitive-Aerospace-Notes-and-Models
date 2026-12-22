function plotEarthRun(Rt, tStart, tFlyby, tBurns, startUtc, flybyUtc, pathKm, runDays)
%PLOTEARTHRUN Clipper's path over my Earth run, from my start to the flyby, seen from above.
%
%   plotEarthRun(Rt, tStart, tFlyby, tBurns, startUtc, flybyUtc, pathKm, runDays)
%
%   Rt        the route table (route.csv), AU
%   tStart    my run's start, TDB s past J2000
%   tFlyby    JPL's closest approach, TDB s past J2000
%   tBurns    epochs of the burns in the run, TDB s past J2000
%   startUtc, flybyUtc   the same two moments as dates, for the labels
%   pathKm    distance Clipper travels over the run, km
%   runDays   the run's length, days
%
arguments
    Rt table
    tStart (1,1) double
    tFlyby (1,1) double
    tBurns (:,1) double
    startUtc (1,1) datetime
    flybyUtc (1,1) datetime
    pathKm (1,1) double
    runDays (1,1) double
end
% Clipper's path over the run and a little over a year of Earth's orbit (so it closes), from the same table
etRoute = (Rt.jd - 2451545)*86400;                 % TDB Julian date to TDB seconds past J2000
pathXY = interp1(etRoute, [Rt.x Rt.y], linspace(tStart, tFlyby, 400).', "spline");
burnXY = interp1(etRoute, [Rt.x Rt.y], tBurns, "spline");
yearOfEarth = etRoute >= tStart - 8*86400 & etRoute <= tStart + 372*86400;
earthXY = [Rt.earthX(yearOfEarth) Rt.earthY(yearOfEarth)];
c = vizColors();
figure(Name="plotEarthRun");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
plot(ax, earthXY(:, 1), earthXY(:, 2), Color=c.ref, LineWidth=1);
plot(ax, pathXY(:, 1), pathXY(:, 2), Color=c.mine, LineWidth=2);
plot(ax, pathXY(1, 1), pathXY(1, 2), "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, burnXY(:, 1), burnXY(:, 2), "d", MarkerSize=10, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, pathXY(end, 1), pathXY(end, 2), "o", MarkerSize=8, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, 0, 0, "o", MarkerSize=8, MarkerFaceColor=c.sun, MarkerEdgeColor="none");
% labels outside the path, away from the Sun
lab = @(p, s) text(ax, p(1) + 0.12*sign(p(1)), p(2) + 0.12*sign(p(2)), s, Color=c.ink, ...
    HorizontalAlignment=ifelse(p(1) >= 0, "left", "right"));
lab(pathXY(1, :), "my start, " + string(startUtc, "d MMM"));
lab(pathXY(end, :), "Earth flyby, " + string(flybyUtc, "d MMM"));
for k = 1:size(burnXY, 1)
    q = 0.6*burnXY(k, :);                                % well inside Earth's orbit, toward the Sun, with a leader
    plot(ax, [burnXY(k, 1) q(1)], [burnXY(k, 2) q(2)], Color=c.ref, LineWidth=0.75);
    text(ax, q(1), q(2), "planned burn", Color=c.ink2, VerticalAlignment="top", HorizontalAlignment="center");
end
text(ax, 0, -1.05, "Earth's orbit", VerticalAlignment="top", HorizontalAlignment="center", Color=c.ink2);
hold(ax, "off");
axis(ax, "equal");
lim = 1.6;
xlim(ax, [-lim lim]);
ylim(ax, [-lim lim]);
xlabel(ax, "AU");
ylabel(ax, "AU");
title(ax, sprintf("%d million km in %d days", round(pathKm/1e6), round(runDays)));
styleAxes(ax, false);
theme(gcf, "light");
end

function s = ifelse(cond, a, b)
if cond
    s = a;
else
    s = b;
end
end
