function T = clipRead(name)
%CLIPREAD Read one of the companion's CSV files, with its UTC columns as datetimes.
%
%   T = clipRead(name)
%
%   name   file name, e.g. "states.csv"; found on the path (the project puts data/ and results/ on it)
%   T      table: lines starting with # are the file's notes and are skipped; text columns are strings;
%          a column named utc, or ending in Utc or _utc, is a datetime in time zone UTC (an empty cell
%          is NaT). Accepted forms: yyyy-MM-dd, yyyy-MM-dd HH:mm, yyyy-MM-dd HH:mm:ss, yyyy-MM-ddTHH:mm:ss.SSSZ
%
%   Errors with clipRead:noFile if no such file is on the path.
%
%   Example: Pf = clipRead("push_fits.csv");   % Pf.startUtc is a UTC datetime
arguments
    name (1,1) string
end
file = which(name);
if isempty(file)
    error("clipRead:noFile", "No file %s on the path (open the project first).", name)
end
T = readtable(file, CommentStyle="#", TextType="string", Delimiter=",", DatetimeType="text");
for c = string(T.Properties.VariableNames)
    if c == "utc" || endsWith(c, ["Utc" "_utc"])
        T.(c) = toUtc(string(T.(c)));
    end
end
end

function t = toUtc(s)
%TOUTC Text in one of the accepted forms to UTC datetimes; empty or missing text gives NaT.
s = replace(replace(s, "T", " "), "Z", "");        % ISO form to "yyyy-MM-dd HH:mm:ss.SSS"
t = NaT(size(s), TimeZone="UTC");
forms = dictionary([23 19 16 10], ["yyyy-MM-dd HH:mm:ss.SSS" "yyyy-MM-dd HH:mm:ss" "yyyy-MM-dd HH:mm" "yyyy-MM-dd"]);
n = strlength(s);
for len = keys(forms).'
    k = n == len;                                 % the form is told by the text's length
    if any(k)
        t(k) = datetime(s(k), InputFormat=forms(len), TimeZone="UTC");
    end
end
end
