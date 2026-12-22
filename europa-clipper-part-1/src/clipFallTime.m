function t1 = clipFallTime(t, y, level)
%CLIPFALLTIME When a sampled series first falls through a level, interpolated between samples.
%
%   t1 = clipFallTime(t, y, level)
%
%   t       sample times: datetime (time zone kept) or numeric
%   y       samples, same length as t
%   level   the level y falls through
%   t1      the first time y goes from above level to at-or-below it, linear between the two samples that
%           bracket the fall; same class as t
%
%   Errors with clipFallTime:noCrossing if y never falls through level.
%
%   Example: t1 = clipFallTime(0:4, [0 10 20 10 0], 15)   % 2.5
arguments
    t (1,:)
    y (1,:) double
    level (1,1) double
end
k = find(y(1:end-1) > level & y(2:end) <= level, 1);
if isempty(k)
    error("clipFallTime:noCrossing", "The series never falls through %g.", level)
end
frac = (y(k) - level)/(y(k) - y(k + 1));
t1 = t(k) + frac*(t(k + 1) - t(k));
end
