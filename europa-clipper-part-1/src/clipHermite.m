function Xq = clipHermite(t, X, tq)
%CLIPHERMITE Cubic Hermite interpolation of a state history (position and velocity).
%
%   Xq = clipHermite(t, X, tq)
%
%   t    1xN node times, strictly increasing (s)
%   X    6xN node states [x;y;z;vx;vy;vz] (km, km/s)
%   tq   query times (s); outside [t(1), t(end)] the answer is NaN
%   Xq   6xM states at the query times; the velocity is the derivative of the position polynomial
%
%   Example: Xq = clipHermite(0:3, [0:3; 0:3; 0:3; ones(3,4)], 1.5);
arguments
    t (1,:) double
    X (6,:) double
    tq (1,:) double
end
Xq = NaN(6, numel(tq));
k = discretize(tq, t);                    % bin of each query; the right edge belongs to the last bin
ok = ~isnan(k);
if ~any(ok)
    return
end
k = k(ok);
q = tq(ok);
h = t(k+1) - t(k);
s = (q - t(k))./h;
s2 = s.^2;
s3 = s.^3;
h00 = 2*s3 - 3*s2 + 1;  h10 = s3 - 2*s2 + s;  h01 = -2*s3 + 3*s2;  h11 = s3 - s2;
d00 = (6*s2 - 6*s)./h;  d10 = 3*s2 - 4*s + 1;  d01 = (-6*s2 + 6*s)./h;  d11 = 3*s2 - 2*s;
p0 = X(1:3,k);  p1 = X(1:3,k+1);  m0 = X(4:6,k);  m1 = X(4:6,k+1);
Xq(:,ok) = [p0.*h00 + m0.*(h.*h10) + p1.*h01 + m1.*(h.*h11); ...
            p0.*d00 + m0.*d10 + p1.*d01 + m1.*d11];
end
