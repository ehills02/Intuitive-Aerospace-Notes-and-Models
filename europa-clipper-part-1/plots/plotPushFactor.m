function plotPushFactor(midDate, cr, crMedian)
%PLOTPUSHFACTOR Sunlight's push factor fitted to each tracked stretch of JPL's path, with its median.
%
%   plotPushFactor(midDate, cr, crMedian)
%
%   midDate    Nx1 datetime, middle of each stretch
%   cr         Nx1 push factor fitted to that stretch (1 = a black panel, 2 = a perfect mirror)
%   crMedian   their median, drawn as a dashed reference line
%
%   Example: plotPushFactor(datetime(2025,1,1) + days(0:30:300)', 1.09 + 0.01*randn(11,1), 1.09)
arguments
    midDate (:,1) datetime
    cr (:,1) double
    crMedian (1,1) double
end
c = vizColors();
figure(Name="plotPushFactor");   % its own figure, so it never draws into another chapter's axes
ax = axes;
plot(ax, midDate, cr, "o", MarkerSize=8, MarkerFaceColor=c.mine, MarkerEdgeColor="w", LineWidth=1.5);
hold(ax, "on");
yline(ax, crMedian, Color=c.ink2, LineWidth=1.5, LineStyle="--");        % after the dates, so the x axis is a time axis
text(ax, midDate(end), crMedian - 0.08, sprintf("median %.2f", crMedian), HorizontalAlignment="right", ...
    VerticalAlignment="top", Color=c.ink);
hold(ax, "off");
ylim(ax, [0 2]);
yticks(ax, 0:0.5:2);
ylabel(ax, "push factor");
xtickformat(ax, "MMM yyyy");
title(ax, sprintf("Steady at about %.2f for nearly two years", crMedian));
subtitle(ax, sprintf("my fits to %d stretches of JPL's tracked path; 2 would be a perfect mirror", numel(cr)), Color=c.ink2);
styleAxes(ax);
theme(gcf, "light");
end
