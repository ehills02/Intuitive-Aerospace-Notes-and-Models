function plotJplEarthPass(X, ca, rSurfKm, altKm)
%PLOTJPLEARTHPASS JPL's predicted pass by Earth, drawn in the plane of the flyby.
%
%   plotJplEarthPass(X, ca, rSurfKm, altKm)
%
%   X         6xN (or 3xN) JPL's path from Earth's centre, km
%   ca        closest approach from clipPeriapsis (fields r, v: position and velocity there)
%   rSurfKm   Earth's surface radius under the pass (km), for the disc
%   altKm     height of closest approach above the surface (km), for the title and label
%
%   Example: plotJplEarthPass(X, clipPeriapsis(t, X), 6378, 3227)
arguments
    X (:,:) double
    ca (1,1) struct
    rSurfKm (1,1) double
    altKm (1,1) double
end
pathKkm = inFlybyPlane(X, ca);                     % drawn in the plane of the pass, thousand km
c = vizColors();
figure(Name="plotJplEarthPass");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
R = rSurfKm/1000;
rectangle(ax, Position=R*[-1 -1 2 2], Curvature=[1 1], FaceColor=c.earth, EdgeColor="none");
text(ax, 0, 0, "Earth", HorizontalAlignment="center", Color=c.ink2);
plot(ax, pathKkm(:, 1), pathKkm(:, 2), Color=c.jpl, LineWidth=2);
[~, k] = min(hypot(pathKkm(:, 1), pathKkm(:, 2)));
plot(ax, pathKkm(k, 1), pathKkm(k, 2), "o", MarkerSize=8, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
text(ax, pathKkm(k, 1) + 2, pathKkm(k, 2), fmtKm(altKm) + " km up", Color=c.ink);
% name the path where it enters the top of the frame
top = find(pathKkm(:, 2) < 34 & pathKkm(:, 2) > 26 & abs(pathKkm(:, 1)) < 30, 1);
if ~isempty(top)
    text(ax, pathKkm(top, 1) + 2, pathKkm(top, 2), "JPL's prediction", Color=c.ink);
end
hold(ax, "off");
axis(ax, "equal");
xlim(ax, [-40 30]);
ylim(ax, [-20 40]);
xlabel(ax, "thousand km");
ylabel(ax, "thousand km");
title(ax, "JPL's prediction passes " + fmtKm(altKm) + " km up, by my reading");
styleAxes(ax);
theme(gcf, "light");
end
