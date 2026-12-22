function t = clipCutoff(fileName)
%CLIPCUTOFF Data cut-off of a JPL navigation file, read from its name.
%
%   t = clipCutoff(fileName)
%
%   JPL's trajectory files carry the last tracking time in their name as dcoYYMMDDhhmm (UTC),
%   e.g. trj_260820-261001-dco2610150529-cruise017-reconstruct-OD094-v1.bsp: tracking to 15 Oct 2026 05:29 UTC.
%
%   fileName   text containing the file name (other text around it is allowed)
%   t          the cut-off, a datetime in UTC
%
%   Errors with clip:noCutoff if the text has no dco stamp.
%
%   Example: t = clipCutoff("trj_260820-261001-dco2610150529-cruise017-reconstruct-OD094-v1.bsp");
arguments
    fileName (1,1) string
end
tok = regexp(fileName, "dco(\d{10})", "tokens", "once");
if isempty(tok)
    error("clip:noCutoff", "No data cut-off (dcoYYMMDDhhmm) in: %s", fileName)
end
t = datetime(tok(1), InputFormat="yyMMddHHmm", TimeZone="UTC");
end
