function s = fmtKm(x)
%FMTKM A whole number with thousands separators, as text: fmtKm(3227.4) is "3,227".
%
%   Example: s = fmtKm(-1488.2)   % "-1,488"
arguments
    x (1,1) double
end
s = regexprep(sprintf("%d", round(x)), "(?<=\d)(?=(\d{3})+$)", ",", "emptymatch");
s = string(s);
end
