function c = clipConstants(name)
%CLIPCONSTANTS Read the companion's constants file into a struct of named values.
%
%   c = clipConstants("constants.csv")
%
%   name   file name, found on the path (the project puts data/ on it)
%   c      struct with one field per row of the file, named by its name column, holding its value
%          (each row's kind, unit and source stay in the file)
%
%   Errors as clipRead does if the file is missing.
%
%   Example: c = clipConstants("constants.csv"); c.gmMars
arguments
    name (1,1) string
end
K = clipRead(name);
c = struct();
for k = 1:height(K)
    c.(K.name(k)) = K.value(k);
end
end
