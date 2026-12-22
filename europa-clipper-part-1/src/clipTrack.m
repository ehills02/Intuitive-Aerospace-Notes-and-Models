function [t, X] = clipTrack(T)
%CLIPTRACK Times and states from a trajectory table.
%
%   [t, X] = clipTrack(T)
%
%   T   table with columns et, x, y, z, vx, vy, vz (TDB s past J2000; km; km/s), one row per sample
%   t   1xN epochs, TDB s past J2000
%   X   6xN states, one column per sample: position (km) over velocity (km/s)
%
%   Errors with clipTrack:badTable if a column is missing.
%
%   Example: [t, X] = clipTrack(clipRead("mars_truth_track.csv"));
arguments
    T table
end
need = ["et" "x" "y" "z" "vx" "vy" "vz"];
missing = setdiff(need, string(T.Properties.VariableNames));
if ~isempty(missing)
    error("clipTrack:badTable", "The table has no column %s.", strjoin(missing, ", "))
end
t = T.et.';
X = [T.x T.y T.z T.vx T.vy T.vz].';
end
