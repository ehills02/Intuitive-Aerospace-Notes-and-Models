function plotSunlightThinning(auStart, auEnd)
%PLOTSUNLIGHTTHINNING Sunlight thins with the square of the distance from the Sun, across the 87-day stretch.
%
%   plotSunlightThinning(auStart, auEnd)
%
%   auStart, auEnd   Clipper's distance from the Sun at the start and end of the stretch (AU)
%
%   Example: plotSunlightThinning(1.95, 2.28)
arguments
    auStart (1,1) double
    auEnd (1,1) double
end
c = vizColors();
figure(Name="plotSunlightThinning");   % its own figure, so it never draws into another chapter's axes
ax = axes;
au = linspace(0.8, 2.6, 200);
plot(ax, au, 1./au.^2, Color=c.ref, LineWidth=2);
hold(ax, "on");
plot(ax, [auStart auEnd], 1./[auStart auEnd].^2, "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
% a falling curve: labels above and to the right of each point
text(ax, auStart + 0.05, 1/auStart^2 + 0.06, sprintf("start: %.2f at %.2f AU", 1/auStart^2, auStart), Color=c.ink);
text(ax, auEnd + 0.03, 1/auEnd^2 - 0.04, sprintf("end: %.2f at %.2f AU", 1/auEnd^2, auEnd), VerticalAlignment="top", Color=c.ink);
text(ax, 1.02, 1/1.02^2, "  1 / distance²", Color=c.ink2, VerticalAlignment="bottom");
hold(ax, "off");
ylim(ax, [0 1.6]);
xlabel(ax, "distance from the Sun (AU)");
ylabel(ax, "sunlight, relative to Earth's");
title(ax, "Sunlight thins as Clipper moves out");
styleAxes(ax);
theme(gcf, "light");
end
