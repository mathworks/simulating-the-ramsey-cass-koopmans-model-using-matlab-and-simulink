%runProjectTests Run all tests with reports across supported releases.

% Copyright 2026 The MathWorks, Inc.

runTestsWithReports()

function runTestsWithReports()

root = fileparts( fileparts( fileparts( mfilename( "fullpath" ) ) ) );
legacy = isMATLABReleaseOlderThan( "R2026b" );
if legacy
    workspace = string( tempname() );
    mkdir( workspace )
    copyfile( fullfile( root, "tbx" ), fullfile( workspace, "tbx" ) )
    copyfile( fullfile( root, "tests" ), fullfile( workspace, "tests" ) )
    mkdir( fullfile( workspace, "resources" ) )
    copyfile( fullfile( root, "resources", "build" ), ...
        fullfile( workspace, "resources", "build" ) )
    prj = matlab.project.createProject( "Folder", workspace, ...
        "Name", "RCK compatibility tests", ...
        "DefinitionFilesType", "FixedPathMultiFile" );
    close( prj )
    prj = openProject( workspace );
    folders = ["tbx", "tbx/rck", "tests", "tests/rck", ...
        "resources/build"];
    for folder = folders
        addPath( prj, folder );
        addFolderIncludingChildFiles( prj, folder );
    end
    category = createCategory( prj, "Classification" );
    createLabel( category, "Test" );
    testFiles = string( {prj.Files.Path} );
    testFiles = testFiles(startsWith( testFiles, ...
        fullfile( workspace, "tests" ) + filesep() ) & ...
        endsWith( testFiles, ".m" ));
    addLabel( prj, testFiles, "Classification", "Test" );
else
    prj = openProject( fullfile( root, "matlab.toml" ) );
end
cleanup = onCleanup( @() close( prj ) );
if ~legacy
    buildtool check
end

reports = fullfile( root, ".buildtool" );
if ~isfolder( reports )
    mkdir( reports )
end
suite = testsuite( fullfile( prj.RootFolder, "tests" ), ...
    "IncludeSubfolders", true );
runner = matlab.unittest.TestRunner.withTextOutput();
runner.addPlugin( matlab.unittest.plugins.FailOnWarningsPlugin() )
runner.addPlugin( ...
    matlab.unittest.plugins.XMLPlugin.producingJUnitFormat( ...
    fullfile( reports, "test-results.xml" ) ) )
coverage = matlab.unittest.plugins.codecoverage.CoberturaFormat( ...
    fullfile( reports, "coverage.xml" ) );
runner.addPlugin( matlab.unittest.plugins.CodeCoveragePlugin.forFolder( ...
    [fullfile( prj.RootFolder, "tbx", "rck" ), ...
    fullfile( prj.RootFolder, "resources", "build" )], ...
    "Producing", coverage ) )
assertSuccess( runner.run( suite ) );

end % runTestsWithReports
