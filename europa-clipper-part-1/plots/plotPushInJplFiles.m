function plotPushInJplFiles(Px, Pr, crMedian, burnDay, dropDay, backDay, before, turned)
%PLOTPUSHINJPLFILES Sunlight's push inside JPL's own trajectory, day by day: it drops when the wings turn.
%
%   plotPushInJplFiles(Px, Pr, crMedian, burnDay, dropDay, backDay, before, turned)
%
%   Px        my daily extraction of the push from JPL's files (push_extracted.csv)
%   Pr        my fits to the tracked days either side of the turn (push_refits.csv)
%   crMedian  my two-year median push factor
%   burnDay   the planned burn's time, which shows as a spike
%   dropDay, backDay   the days the push drops and comes back
%   before, turned     the push before the turn and with the wings turned (medians)
%
arguments
    Px table
    Pr table
    crMedian (1,1) double
    burnDay (:,1) datetime
    dropDay (1,1) datetime
    backDay (1,1) datetime
    before (1,1) double
    turned (1,1) double
end
isPred = Px.file == "prediction";
clue = struct(day=Px.start_utc(isPred), push=Px.crEq(isPred), trackedDay=Px.start_utc(~isPred), trackedPush=Px.crEq(~isPred), ...
    fitStart=Pr.startUtc(1:2), fitEnd=Pr.endUtc(1:2), fitPush=Pr.Cr(1:2), median=crMedian, burnDay=burnDay, ...
    dropDay=dropDay, backDay=backDay, before=before, turned=turned);
c = vizColors();
figure(Name="plotPushInJplFiles");   % its own figure, so it never draws into another chapter's axes
ax = axes;
top = 1.4;                                          % the burn's spike runs off the top; it is a burn, not sunlight
plot(ax, clue.day, min(clue.push, top), Color=c.jpl, LineWidth=2);
hold(ax, "on");
scatter(ax, clue.trackedDay, clue.trackedPush, 14, "filled", MarkerFaceColor=c.jpl, MarkerFaceAlpha=0.35, MarkerEdgeColor="none");
for k = 1:numel(clue.fitPush)
    plot(ax, [clue.fitStart(k) clue.fitEnd(k)], clue.fitPush(k)*[1 1], Color=c.mine, LineWidth=3);
end
yline(ax, clue.median, Color=c.ink2, LineWidth=1.5, LineStyle="--");     % after the dates, so the x axis is a time axis
xline(ax, clue.dropDay, Color=c.ref, LineWidth=1);
xline(ax, clue.backDay, Color=c.ref, LineWidth=1);
% labels in the clear space beside what they name
mid = clue.dropDay + (clue.backDay - clue.dropDay)/2;
text(ax, mid, clue.median + 0.03, sprintf("my first try kept %.2f", clue.median), HorizontalAlignment="center", ...
    VerticalAlignment="bottom", Color=c.ink2);
text(ax, mid, clue.turned - 0.06, sprintf("%.2f in JPL's prediction, %.0f%% of before", clue.turned, ...
    100*clue.turned/clue.before), HorizontalAlignment="center", VerticalAlignment="top", Color=c.ink);
text(ax, clue.burnDay - days(2), top - 0.02, "burn", HorizontalAlignment="right", VerticalAlignment="top", Color=c.ink2);
text(ax, clue.dropDay, 0.04, " " + string(clue.dropDay, "d MMM"), Color=c.ink2, VerticalAlignment="bottom");
text(ax, clue.backDay, 0.04, string(clue.backDay, "d MMM") + " ", Color=c.ink2, VerticalAlignment="bottom", HorizontalAlignment="right");
hold(ax, "off");
ylim(ax, [0 top]);
ylabel(ax, "push factor inside JPL's trajectory");
xtickformat(ax, "d MMM");
title(ax, "From " + string(clue.dropDay, "d MMM") + " to " + string(clue.backDay, "d MMM") + " the push is about a third");
subtitle(ax, "line: JPL's prediction; dots: days JPL tracked; orange: my fits to them", Color=c.ink2);
styleAxes(ax);
theme(gcf, "light");
end
