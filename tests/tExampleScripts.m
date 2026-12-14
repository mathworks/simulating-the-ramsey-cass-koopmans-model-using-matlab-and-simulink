classdef tExampleScripts < matlab.unittest.TestCase
    %tExampleScripts Check warning-free example execution.

    methods ( TestMethodSetup )

        function preserveFigures( testCase )

            figures = findall( groot(), "Type", "figure" );
            visibility = get( groot(), "DefaultFigureVisible" );
            testCase.addTeardown( @() restoreFigures( ...
                figures, visibility ) )
            set( groot(), "DefaultFigureVisible", "off" )

        end % preserveFigures

    end % methods ( TestMethodSetup )

    methods ( Test )

        function tCreateRCKModelIsWarningFree( testCase )

            testCase.verifyWarningFree( @runModel, ...
                "createRCKModel must run without warnings or errors." )

        end % tCreateRCKModelIsWarningFree

        function tTimeEliminationIsWarningFree( testCase )

            testCase.verifyWarningFree( @runTimeElimination, ...
                "The time-elimination example must be warning-free." )

        end % tTimeEliminationIsWarningFree

    end % methods ( Test )

end % classdef

function runModel()

createRCKModel

end % runModel

function runTimeElimination()

createRCKModelTimeElim

end % runTimeElimination

function restoreFigures( originalFigures, visibility )

set( groot(), "DefaultFigureVisible", visibility )
figures = findall( groot(), "Type", "figure" );
delete( setdiff( figures, originalFigures ) )

end % restoreFigures
