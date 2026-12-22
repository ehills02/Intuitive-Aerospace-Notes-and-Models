function eph = clipEphemeris(file)
%CLIPEPHEMERIS Read the planet position tables the propagator re-centres with.
%
%   eph = clipEphemeris("data/ephemeris.csv") returns a struct with one field per
%   body (Mars, Earth). Each has t (1xN, TDB s past J2000) and X (6xN, km and km/s,
%   relative to the Sun, J2000 axes).
%
%   file   CSV with columns body, et, x, y, z, vx, vy, vz; lines starting with #
%          are comments that name the source file and epochs
%
%   Example: eph = clipEphemeris(fullfile("data", "ephemeris.csv"));
arguments
    file (1,1) string
end
T = readtable(file, CommentStyle="#", TextType="string", Delimiter=",");
eph = struct();
for b = unique(T.body).'
    r = T(T.body == b, :);
    eph.(b) = struct(t=r.et.', X=[r.x r.y r.z r.vx r.vy r.vz].');
end
end
