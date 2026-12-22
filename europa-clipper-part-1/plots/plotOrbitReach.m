function plotOrbitReach(nearAU, farAU, dvEarth, jupiterAU, vinfJpl)
%PLOTORBITREACH How far out Clipper's orbit around the Sun reaches after launch, after Mars and after Earth.
%
%   plotOrbitReach(nearAU, farAU, dvEarth, jupiterAU, vinfJpl)
%
%   nearAU     1x3 nearest distance from the Sun of each orbit (after launch, after Mars, after Earth), AU
%   farAU      1x3 farthest distance of each, AU
%   dvEarth    Earth flyby's change in speed around the Sun, km/s
%   jupiterAU  Jupiter's distance from the Sun at Clipper's arrival, AU
%   vinfJpl    JPL's speeds relative to Earth leaving it and arriving back, km/s
%
arguments
    nearAU (1,3) double
    farAU (1,3) double
    dvEarth (1,1) double
    jupiterAU (1,1) double
    vinfJpl (1,2) double
end
% Each orbit drawn as its ellipse, nearest point to the Sun on the left of the x-axis, farthest on the right
orbitXY = cell(1, 3);
for k = 1:3
    orbitXY{k} = orbitOutline(nearAU(k), farAU(k));
end
c = vizColors();
figure(Name="plotOrbitReach");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
th = linspace(0, 2*pi, 361);
plot(ax, cos(th), sin(th), Color=c.ref, LineWidth=1);
plot(ax, jupiterAU*cos(th), jupiterAU*sin(th), Color=c.ref, LineWidth=1);
% Earth's orbit named outside the crowded middle, below the orbits, joined by a thin leader
plot(ax, [cosd(235) -1.3], [sind(235) -2.75], Color=c.ref, LineWidth=0.75);
text(ax, -1.3, -2.8, "Earth's orbit", VerticalAlignment="top", HorizontalAlignment="center", Color=c.ink2);
text(ax, 0, jupiterAU - 0.2, "Jupiter's distance at arrival", VerticalAlignment="top", HorizontalAlignment="center", Color=c.ink2);
% after launch and after Mars in thin JPL blue, after Earth (the one that reaches Jupiter) bold
styles = {{c.ref, 1.5, "-"}, {c.jpl, 1.5, "--"}, {c.jpl, 2.5, "-"}};
names = ["after launch" "after Mars" "after Earth"];
for k = 1:numel(orbitXY)
    s = styles{k};
    p = orbitXY{k};
    plot(ax, p(:, 1), p(:, 2), Color=s{1}, LineWidth=s{2}, LineStyle=s{3});
    plot(ax, farAU(k), 0, "o", MarkerSize=8, MarkerFaceColor=s{1}, MarkerEdgeColor="w", LineWidth=1.5);
end
% far-point labels: the last just outside its dot, the two inner ones in the clear space inside the last
% orbit, each joined to its dot by a thin leader
labXY = [3.3 0.9; 3.3 -0.9; farAU(end) + 0.25 0];
for k = 1:numel(orbitXY)
    if k < numel(orbitXY)
        plot(ax, [farAU(k) labXY(k, 1) - 0.1], [0 labXY(k, 2)], Color=c.ref, LineWidth=0.75);
    end
    text(ax, labXY(k, 1), labXY(k, 2), sprintf("%s: %.2f AU", names(k), farAU(k)), HorizontalAlignment="left", Color=c.ink);
end
plot(ax, 0, 0, "o", MarkerSize=8, MarkerFaceColor=c.sun, MarkerEdgeColor="none");
hold(ax, "off");
axis(ax, "equal");
xlim(ax, [-jupiterAU - 0.5, jupiterAU + 4.5]);
ylim(ax, [-jupiterAU - 0.4, jupiterAU + 0.4]);
xlabel(ax, "AU from the Sun");
ylabel(ax, "AU");
title(ax, sprintf("Earth's flyby adds %.1f km/s and the orbit reaches %.2f AU, by my calculation", dvEarth, farAU(end)));
subtitle(ax, [sprintf("JPL: %.2f km/s relative to Earth leaving it, %.2f arriving back", vinfJpl(1), vinfJpl(2)) ...
    "two-body orbits through JPL's states, nearest point to the Sun on the left"], Color=c.ink2);
styleAxes(ax, false);
theme(gcf, "light");
end
