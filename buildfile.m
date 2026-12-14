function plan = buildfile()
%buildfile Build file for the Simulating the Ramsey-Cass-Koopmans Model
% using MATLAB and Simulink toolbox.

% Copyright 2016-2026 The MathWorks, Inc.

% Define the build plan.
plan = buildplan( localfunctions() );

% Folders of interest.
prj = plan.RootFolder;
tbx = fullfile( prj, "tbx" );
code = fullfile( tbx, tbxname() );
tests = fullfile( prj, "tests" );

% Package the toolbox by default.
plan.DefaultTasks = "package";

% Add the clean task.
plan("clean") = matlab.buildtool.tasks.CleanTask();

% Add the check task group.
plan("check:code") = matlab.buildtool.tasks.CodeIssuesTask( prj, ...
    "IncludeSubfolders", true, ...
    "Configuration", "factory", ...
    "Description", ...
    "Assert that there are no code issues in the project.", ...
    "ErrorThreshold", 0, ...
    "WarningThreshold", 0, ...
    "InfoThreshold", 0 );

plan("check:project") = matlab.buildtool.Task( ...
    "Description", "Run MATLAB project checks", ...
    "Actions", @checkProject, ...
    "Inputs", prj );

plan("check:version") = matlab.buildtool.Task( ...
    "Description", "Check Contents.m and matlab.toml versions match", ...
    "Actions", @checkVersion );

% Add a test task.
plan("test") = matlab.buildtool.tasks.TestTask( tests, ...
    "Strict", true, ...
    "Description", "Assert that all project tests pass.", ...
    "SourceFiles", [code, fullfile( prj, "resources", "build" )], ...
    "RunOnlyImpactedTests", true, ...
    "TestResults", ".buildtool/test-results.xml", ...
    "CodeCoverageResults", ".buildtool/coverage.xml", ...
    "Dependencies", "check" );

% Add a task to export the main script as a PDF.
plan("doc") = matlab.buildtool.Task( ...
    "Dependencies", "test", ...
    "Description", "Export the main script as a PDF.", ...
    "Inputs", fullfile( code, "createRCKModel.m" ), ...
    "Outputs", fullfile( code, "createRCKModel.pdf" ), ...
    "Actions", @exportPDF );

% Add the release notes task.
plan("releaseNotes") = matlab.buildtool.Task( ...
    "Description", "Extract Markdown notes for the package version.", ...
    "Inputs", [fullfile( code, "Changelog.md" ), ...
        fullfile( prj, "matlab.toml" )], ...
    "Outputs", fullfile( prj, ".buildtool", "release-notes.md" ), ...
    "Dependencies", "check:version", ...
    "Actions", @writeReleaseNotes );

% Add the package task.
plan("package") = matlab.buildtool.tasks.PackageTask( ...
    "Ramsey_Cass_Koopmans", ...
    "Dependencies", ["doc", "releaseNotes"] );
% Validate the tag before creating the package.
plan("package").Actions = [@versionPackage, plan("package").Actions];

% Recheck the release tag on every package build.
plan("package").DisableIncremental = true;
plan("package").DisableOutputCache = true;

end % buildfile

function name = tbxname()
%TBXNAME Toolbox short name.

name = "rck";

end % tbxname

function [versionName, versionString] = toolboxVersion()
%TOOLBOXVERSION Read the toolbox name and version from Contents.m.

v = ver( tbxname() );
versionName = v(1).Name;
versionString = v(1).Version;

end % toolboxVersion

function checkProject( ~ )
%CHECKPROJECT Identify and report any project issues.

% Update the project dependencies.
prj = currentProject();
prj.updateDependencies();

% Run the checks.
checkResults = table( prj.runChecks() );

% Log any failed checks.
passed = checkResults.Passed;
notPassed = ~passed;
if any( notPassed )
    disp( checkResults(notPassed, :) )
else
    fprintf( 1, "** All project checks passed.\n\n" )
end % if

% Check that all checks have passed.
assert( all( passed ), ...
    "buildfile:checkProject:ProjectCheckFailed", ...
    "At least one project check has failed. " + ...
    "Resolve the failure(s) shown above to continue." )

end % checkProject

function checkVersion( ~ )
%CHECKVERSION Ensure Contents.m and matlab.toml versions match.

[versionName, versionString] = toolboxVersion();

% Check package version for consistency.
toml = string( splitlines( fileread( "matlab.toml" ) ) );
versionLine = toml(startsWith( toml, "version = " ));
assert( isscalar( versionLine ), ...
    "buildfile:checkVersion:InvalidPackageVersion", ...
    "matlab.toml must declare exactly one package version." )
tomlVersion = strip( extractAfter( versionLine, "version = " ), ...
    "both", """" );
assert( versionString == tomlVersion, ...
    "buildfile:checkVersion:VersionPackageMismatch", ...
    "%s version %s (from Contents.m) does not " + ...
    "match the package version %s (in matlab.toml).", ...
    versionName, versionString, tomlVersion )

% Require nonempty release notes for the package version.
extractReleaseNotes( fullfile( "tbx", tbxname(), "Changelog.md" ), ...
    versionString );

end % checkVersion

function exportPDF( context )
%EXPORTPDF Generate a PDF version of the main example script.

% Define the task inputs and output.
task = context.Task;
docIn = task.Inputs.Path;
docOut = task.Outputs.Path;

% Preserve figures that were open before the export.
figures = findall( groot(), "Type", "figure" );
cleanup = onCleanup( @() closeNewFigures( figures ) );

% Export the script to PDF.
export( docIn, docOut, ...
    "Format", "pdf", ...
    "Run", true );

end % exportPDF

function versionPackage( ~ )
%VERSIONPACKAGE Ensure the package version matches the release tag.

% Check version and tag compatibility for release.
ref = string( getenv( "GITHUB_REF" ) );
if startsWith( ref, "refs/tags/v" )
    [versionName, versionString] = toolboxVersion();
    gitTagNumber = extractAfter( ref, "refs/tags/v" );
    assert( versionString == gitTagNumber, ...
        "buildfile:versionPackage:VersionTagMismatch", ...
        "%s package version %s (from Contents.m) does not " + ...
        "match the current Git tag number (%s).", ...
        versionName, versionString, gitTagNumber )
end % if

end % versionPackage

function closeNewFigures( originalFigures )
%CLOSENEWFIGURES Delete only figures created during export.

figures = findall( groot(), "Type", "figure" );
delete( setdiff( figures, originalFigures ) )

end % closeNewFigures

function writeReleaseNotes( context )
%WRITERELEASENOTES Write the package version's Markdown release notes.

[~, versionString] = toolboxVersion();
root = context.Plan.RootFolder;
notes = extractReleaseNotes( ...
    fullfile( root, "tbx", tbxname(), "Changelog.md" ), versionString );
output = context.Task.Outputs.Path;
folder = fileparts( output );
if ~isfolder( folder )
    mkdir( folder )
end % if
writelines( notes, output )

end % writeReleaseNotes
