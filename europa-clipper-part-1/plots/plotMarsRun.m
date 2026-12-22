function plotMarsRun(hoursFromCA, errKm, errCA, errJpl, daysOut)
%PLOTMARSRUN How far my Mars run is from JPL's reconstruction through the flyby, against JPL's own estimate.
%
%   plotMarsRun(hoursFromCA, errKm, errCA, errJpl, daysOut)
%
%   hoursFromCA  1xN hours from JPL's closest approach
%   errKm        1xN distance of my run from JPL's reconstruction (km); NaN where the reconstruction has no data
%   errCA        my distance at closest approach (km)
%   errJpl       JPL's pre-flyby estimate, scored the same way (km)
%   daysOut      whole days from the end of JPL's tracking to the flyby
%
%   Example: plotMarsRun(-20:0.5:10, 0.3*ones(1,61), 0.29, 0.27, 4)
arguments
    hoursFromCA (1,:) double
    errKm (1,:) double
    errCA (1,1) double
    errJpl (1,1) double
    daysOut (1,1) double
end
c = vizColors();
figure(Name="plotMarsRun");   % its own figure, so it never draws into another chapter's axes
ax = axes;
semilogy(ax, hoursFromCA, errKm, Color=c.mine, LineWidth=2);
hold(ax, "on");
plot(ax, 0, errJpl, "d", MarkerSize=10, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, 0, errCA, "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
% labels left of the points (the curve rises to the right of closest approach)
text(ax, -0.6, errCA*1.25, sprintf("my run: %.2f km", errCA), HorizontalAlignment="right", Color=c.ink);
text(ax, -0.6, errJpl*0.8, sprintf("JPL's own estimate: %.2f km", errJpl), HorizontalAlignment="right", Color=c.ink);
xline(ax, 0, Color=c.ref, LineWidth=1, LineStyle="--");
hold(ax, "off");
ylim(ax, [0.1 20]);
yticks(ax, [0.1 1 10]);
yticklabels(ax, ["0.1" "1" "10"]);
xlabel(ax, "hours from JPL's closest approach to Mars");
ylabel(ax, "km from JPL's reconstruction");
title(ax, sprintf("At closest approach my run is %.2f km from where Clipper flew", errCA));
subtitle(ax, sprintf("JPL's tracking had ended %d days before the flyby", daysOut), Color=c.ink2);
styleAxes(ax);
theme(gcf, "light");
end
