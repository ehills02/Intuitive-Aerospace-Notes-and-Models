function plotPostedFits(postDay, isStart, marsDay, nPosted, gapDays)
%PLOTPOSTEDFITS The fits JPL posted between launch and the Earth flyby, one mark per fit.
%
%   plotPostedFits(postDay, isStart, marsDay, nPosted, gapDays)
%
%   postDay   Nx1 datetime, the day each fit was first posted
%   isStart   Nx1 logical, true for the fits my runs start from
%   marsDay   datetime of the Mars flyby (a grey reference line)
%   nPosted   number of fits (for the title)
%   gapDays   median days between postings (for the subtitle)
%
%   Example: plotPostedFits(datetime(2025,1,1) + days(0:20:400)', false(21,1), datetime(2025,3,1), 21, 20)
arguments
    postDay (:,1) datetime
    isStart (:,1) logical
    marsDay (1,1) datetime
    nPosted (1,1) double
    gapDays (1,1) double
end
c = vizColors();
figure(Name="plotPostedFits");   % its own figure, so it never draws into another chapter's axes
ax = axes;
hold(ax, "on");
marsDay.TimeZone = postDay.TimeZone;
xline(ax, marsDay, Color=c.ref, LineWidth=1.5, LineStyle="--");
text(ax, marsDay, 1.58, " Mars flyby", Color=c.ink2, VerticalAlignment="top");
for d = postDay(~isStart).'
    plot(ax, [d d], [0 1], Color=c.jpl, LineWidth=2);
end
for d = postDay(isStart).'
    plot(ax, [d d], [0 1.12], Color=c.mine, LineWidth=3);
end
s = postDay(isStart);
text(ax, s(1), 1.14, "my Mars run ", HorizontalAlignment="right", VerticalAlignment="bottom", Color=c.ink);
text(ax, s(end), 1.14, "my Earth run ", HorizontalAlignment="right", VerticalAlignment="bottom", Color=c.ink);
hold(ax, "off");
ylim(ax, [0 1.6]);
xlim(ax, [min(postDay) - days(30), max(postDay) + days(30)]);
yticks(ax, []);
xtickformat(ax, "MMM yyyy");
title(ax, sprintf("%d fits posted between launch and the Earth flyby", nPosted));
subtitle(ax, sprintf("a median of %d days apart; each line is one fit JPL posted", gapDays), Color=c.ink2);
styleAxes(ax, false);
ax.YColor = "none";
theme(gcf, "light");
end
