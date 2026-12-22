function ca = clipPeriapsis(t, X)
%CLIPPERIAPSIS Closest approach of a sampled track relative to a body.
%
%   ca = clipPeriapsis(t, X)
%
%   t    1xN epochs (s), strictly increasing
%   X    6xN states relative to the body (km, km/s)
%   ca   struct: t (epoch of closest approach, s), r (3x1 km), v (3x1 km/s), rp (km)
%
%   Finds where r.v goes from negative to positive, by cubic Hermite interpolation
%   between the samples. Errors with clip:noPeriapsis if it never does.
%
%   Example: ca = clipPeriapsis(0:10, [10*ones(1,11); -5:5; zeros(1,11); zeros(1,11); ones(1,11); zeros(1,11)]);
arguments
    t (1,:) double
    X (6,:) double
end
rv = sum(X(1:3,:).*X(4:6,:), 1);
k = find(rv(1:end-1) < 0 & rv(2:end) >= 0, 1, "first");
if isempty(k)
    error("clip:noPeriapsis", "r.v never goes from negative to positive in this track.")
end
tca = t(k) + fzero(@(u) rvDot(t, X, t(k) + u), [0, t(k+1) - t(k)], optimset(TolX=1e-10));   % solve on u = t - t(k): TolX is relative to |x|
Xc = clipHermite(t, X, tca);
ca = struct(t=tca, r=Xc(1:3), v=Xc(4:6), rp=norm(Xc(1:3)));
end

function y = rvDot(t, X, tq)
Xq = clipHermite(t, X, tq);
y = dot(Xq(1:3), Xq(4:6));
end
