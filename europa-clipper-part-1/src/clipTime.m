function utc = clipTime(et)
%CLIPTIME Convert TDB seconds past J2000 to a UTC datetime, as propagateOrbit wants it.
%
%   utc = clipTime(et) returns datetimes (UTC) the same shape as et.
%
%   et    TDB seconds past J2000 (the time scale of JPL's trajectory files).
%
%   ET - UTC = 32.184 s + 37 leap seconds + a small yearly wobble (SPICE's
%   leap-second kernel, naif0012.tls: K = 0.001657 s, EB = 0.01671,
%   M = 6.239996 rad + 1.99096871e-7 rad/s). No leap second falls between
%   2017 and 2034, so 37 holds for every date in this study.
%
%   Example: utc = clipTime(8.0e8);
arguments
    et double
end
M = 6.239996 + 1.99096871e-7*et;           % Earth's mean anomaly, rad
E = M + 1.671e-2*sin(M);                   % eccentric anomaly
d = 32.184 + 37 + 1.657e-3*sin(E);         % ET - UTC, s
utc = datetime(2000,1,1,12,0,0,TimeZone="UTC") + seconds(et - d);
end
