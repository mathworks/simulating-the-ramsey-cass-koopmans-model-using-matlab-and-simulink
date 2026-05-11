classdef tExampleScripts < matlab.unittest.TestCase
    %TEXAMPLESCRIPTS Test that the example scripts run without errors.

    methods ( Test )

        function tCreateRCKModelRunsWithoutErrors( testCase )
            
            try
                createRCKModel
                success = true;
            catch
                success = false;
            end % try/catch

            testCase.verifyTrue( success, ...
                "The script createRCKModel did not run " + ...
                "without errors." )

        end % tCreateRCKModelRunsWithoutErrors

        function tCreateRCKModelTimeElimRunsWithoutErrors( testCase )

            try
                createRCKModelTimeElim
                success = true;
            catch
                success = false;
            end % try/catch

            testCase.verifyTrue( success, ...
                "The script createRCKModelTimeElim did not run " + ...
                "without errors." )

        end % tCreateRCKModelTimeElimRunsWithoutErrors

    end % methods ( Test )

end % classdef