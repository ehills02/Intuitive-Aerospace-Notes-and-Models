function plotDrift(day, driftKm, burnDay, weeksAfterMars, daysBeforeFlyby)
%PLOTDRIFT How far a prediction started after Mars drifts from JPL's tracked path, day by day.
%
%   plotDrift(day, driftKm, burnDay, weeksAfterMars, daysBeforeFlyby)
%
%   day              Nx1 datetime, one per day
%   driftKm          Nx1 distance from JPL's tracked path (km)
%   burnDay          Kx1 datetime, JPL's planned burns in the run
%   weeksAfterMars   whole weeks from Mars to the start (subtitle)
%   daysBeforeFlyby  days from the last point to the Earth flyby (title)
%
%   Example: plotDrift(datetime(2025,4,16) + days(0:10)', (0:10)'.^2, datetime(2025,4,20), 6, 2)
arguments
    day (:,1) datetime
    driftKm (:,1) double
    burnDay (:,1) datetime
    weeksAfterMars (1,1) double
    daysBeforeFlyby (1,1) double
end
c = vizColors();
figure(Name="plotDrift");   % its own figure, so it never draws into another chapter's axes
ax = axes;
plot(ax, day, driftKm, Color=c.mine, LineWidth=2);
hold(ax, "on");
burnDay.TimeZone = day.TimeZone;
yb = interp1(day, driftKm, burnDay);
plot(ax, burnDay, yb, "d", MarkerSize=10, MarkerFaceColor=c.jpl, MarkerEdgeColor="w", LineWidth=1.5);
% one label for the three diamonds, below and right of the first (the curve rises away from it)
text(ax, burnDay(1) + days(20), yb(1) + 250, sprintf("JPL's planned burns (%d)", numel(burnDay)), ...
    VerticalAlignment="bottom", Color=c.ink2);
plot(ax, day(end), driftKm(end), "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
text(ax, day(end), driftKm(end) + 350, fmtKm(driftKm(end)) + " km", HorizontalAlignment="right", ...
    VerticalAlignment="bottom", Color=c.ink);
hold(ax, "off");
ylim(ax, [0 1.15*max(driftKm)]);
ylabel(ax, "km from JPL's tracked path");
xtickformat(ax, "MMM yyyy");
title(ax, sprintf("About %s km off, %d days before the Earth flyby", fmtKm(round(driftKm(end), -2)), daysBeforeFlyby));
subtitle(ax, sprintf("my prediction from %d weeks after Mars, with JPL's planned burns", weeksAfterMars), Color=c.ink2);
styleAxes(ax);
theme(gcf, "light");
end
