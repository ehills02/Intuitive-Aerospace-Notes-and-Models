function B = clipBurns(T, t1, t2)
%CLIPBURNS The burns between two epochs, ready for clipFlight.
%
%   B = clipBurns(T, t1, t2)
%
%   T    burns table (columns et, dvx, dvy, dvz; TDB s past J2000 and m/s), e.g. clipRead("burns.csv")
%   t1   start of the window, TDB s past J2000 (excluded)
%   t2   end of the window, TDB s past J2000 (excluded)
%   B    Kx4 [et, dvx, dvy, dvz] with the velocity change in km/s, the rows strictly inside the window,
%        in the table's order; 0x4 if none
%
%   Errors with clipBurns:badWindow if t2 is not after t1.
%
%   Example: B = clipBurns(clipRead("burns.csv"), t0, tEnd);
arguments
    T table
    t1 (1,1) double
    t2 (1,1) double
end
if t2 <= t1
    error("clipBurns:badWindow", "The window must end after it starts.")
end
in = T.et > t1 & T.et < t2;
B = [T.et(in), [T.dvx(in) T.dvy(in) T.dvz(in)]/1000];
end
