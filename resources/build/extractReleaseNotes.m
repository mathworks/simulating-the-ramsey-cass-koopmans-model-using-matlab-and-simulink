function notes = extractReleaseNotes( changelogFile, versionString )
%extractReleaseNotes Read one nonempty version section as Markdown.

% Copyright 2026 The MathWorks, Inc.

arguments ( Input )
    changelogFile (1, 1) string {mustBeFile}
    versionString (1, 1) string {mustBeNonzeroLengthText}
end
arguments ( Output )
    notes (1, 1) string
end

lines = readlines( changelogFile );
heading = "## Version " + versionString;
startIndex = find( strip( lines ) == heading );
assert( isscalar( startIndex ), ...
    "RCK:extractReleaseNotes:InvalidVersionSection", ...
    "The changelog must contain exactly one section for version %s.", ...
    versionString )
nextHeading = find( startsWith( strip( lines ), "## Version " ) & ...
    (1:numel( lines )).' > startIndex, 1 );
endIndex = numel( lines );
if ~isempty( nextHeading )
    endIndex = nextHeading - 1;
end
body = strip( lines(startIndex+1:endIndex) );
assert( any( strlength( body ) > 0 ), ...
    "RCK:extractReleaseNotes:EmptyVersionSection", ...
    "The changelog section for version %s contains no release notes.", ...
    versionString )
notes = strip( join( lines(startIndex:endIndex), newline() ) );

end % extractReleaseNotes
