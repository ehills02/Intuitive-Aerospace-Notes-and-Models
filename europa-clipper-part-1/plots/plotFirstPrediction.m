function plotFirstPrediction(Xjpl, caJpl, Xmine, rSurfKm, altJ, altMine)
%PLOTFIRSTPREDICTION My first prediction of the Earth flyby beside JPL's, in the plane of JPL's flyby.
%
%   plotFirstPrediction(Xjpl, caJpl, Xmine, rSurfKm, altJ, altMine)
%
%   Xjpl      6xN JPL's predicted path from Earth's centre, km
%   caJpl     JPL's closest approach (clipPeriapsis), which sets the plane of the drawing
%   Xmine     6xM my first prediction's path from Earth's centre, km
%   rSurfKm   Earth's surface radius under the pass, km
%   altJ, altMine   the two heights at closest approach, km
%
arguments
    Xjpl (:,:) double
    caJpl (1,1) struct
    Xmine (:,:) double
    rSurfKm (1,1) double
    altJ (1,1) double
    altMine (1,1) double
end
% Both passes drawn in the plane of JPL's pass, thousand km
pathJpl = inFlybyPlane(Xjpl, caJpl);
pathMine = inFlybyPlane(Xmine, caJpl);
c = vizColors();
figure(Name="plotFirstPrediction");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
R = rSurfKm/1000;
rectangle(ax, Position=R*[-1 -1 2 2], Curvature=[1 1], FaceColor=c.earth, EdgeColor="none");
text(ax, 0, 0, "Earth", HorizontalAlignment="center", Color=c.ink2);
plot(ax, pathJpl(:, 1), pathJpl(:, 2), Color=c.jpl, LineWidth=2);
plot(ax, pathMine(:, 1), pathMine(:, 2), Color=c.mine, LineWidth=2);
[~, kJ] = min(hypot(pathJpl(:, 1), pathJpl(:, 2)));
[~, kM] = min(hypot(pathMine(:, 1), pathMine(:, 2)));
plot(ax, pathJpl(kJ, 1), pathJpl(kJ, 2), "o", MarkerSize=8, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, pathMine(kM, 1), pathMine(kM, 2), "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
% labels beside each closest point: JPL's on the inside, mine on the outside
text(ax, pathJpl(kJ, 1) - 1, pathJpl(kJ, 2) - 9, "JPL: " + fmtKm(altJ) + " km up", HorizontalAlignment="right", Color=c.ink);   % below Earth's disc
text(ax, pathMine(kM, 1) + 1.5, pathMine(kM, 2), "mine", Color=c.ink);   % its height is in the title, as the gap
hold(ax, "off");
axis(ax, "equal");
xlim(ax, [-40 30]);
ylim(ax, [-20 40]);
xlabel(ax, "thousand km");
ylabel(ax, "thousand km");
title(ax, "My first prediction passes " + fmtKm(altMine - altJ) + " km farther out");
styleAxes(ax);
theme(gcf, "light");
end
