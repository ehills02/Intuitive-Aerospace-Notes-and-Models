function plotWingTurnRange(shinyPct, typicalPct, jplPct, lightPct, wingAngle)
%PLOTWINGTURNRANGE My plate model's range for the push with the wings turned, against what JPL's file shows.
%
%   plotWingTurnRange(shinyPct, typicalPct, jplPct, lightPct, wingAngle)
%
%   shinyPct, typicalPct   the model's push with the wings turned, % of before, at the two cell cases
%   jplPct                 the push in JPL's trajectory, % of before
%   lightPct               the share of light each turned wing catches, % (cos of the angle)
%   wingAngle              the wings' planned angle to the Sun (deg), for the title
%
%   Example: plotWingTurnRange(34, 41, 35, 31, 72)
arguments
    shinyPct (1,1) double
    typicalPct (1,1) double
    jplPct (1,1) double
    lightPct (1,1) double
    wingAngle (1,1) double
end
c = vizColors();
figure(Name="plotWingTurnRange");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
plot(ax, [shinyPct typicalPct], [2 2], Color=c.mine, LineWidth=10);
plot(ax, jplPct, 1, "d", MarkerSize=12, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
plot(ax, lightPct, 0, "o", MarkerSize=9, MarkerFaceColor=c.ref, MarkerEdgeColor="w", LineWidth=1.5);
text(ax, typicalPct + 0.6, 2, sprintf("my model: %.0f to %.0f%%", shinyPct, typicalPct), Color=c.ink);
text(ax, shinyPct - 0.6, 2, "shiny cells", HorizontalAlignment="right", Color=c.ink2);
text(ax, typicalPct, 2.28, "typical", HorizontalAlignment="center", Color=c.ink2);
text(ax, jplPct + 0.8, 1, sprintf("JPL's trajectory: %.0f%%", jplPct), Color=c.ink);
text(ax, lightPct + 0.8, 0, sprintf("light each wing catches: %.0f%%", lightPct), Color=c.ink);
hold(ax, "off");
xlim(ax, [25 55]);
ylim(ax, [-0.6 2.7]);
yticks(ax, []);
xlabel(ax, "% of the push before the turn");
title(ax, sprintf("With the wings turned %.0f° from the Sun the push falls to %.0f to %.0f%%", wingAngle, shinyPct, typicalPct));
styleAxes(ax);
ax.YGrid = "off";
ax.YColor = "none";
theme(gcf, "light");
end
