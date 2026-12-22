function et = clipEpoch(utc)
%CLIPEPOCH Convert a UTC date and time to TDB seconds past J2000 (the inverse of clipTime).
%
%   et = clipEpoch(utc) with utc a datetime or text such as "2026-11-23 19:00:36".
%
%   Example: et = clipEpoch("2026-12-03 20:14:11");
arguments
    utc (1,:) {mustBeA(utc, ["datetime" "string" "char"])}
end
if ~isdatetime(utc)
    utc = datetime(string(utc), TimeZone="UTC");
end
utc.TimeZone = "UTC";
sec = seconds(utc - datetime(2000,1,1,12,0,0, TimeZone="UTC"));   % UTC seconds past J2000 noon
et = sec + 69.184;
for k = 1:3                                % ET - UTC wobbles by a millisecond with the date: iterate
    et = sec + (et - seconds(clipTime(et) - datetime(2000,1,1,12,0,0, TimeZone="UTC")));
end
end
