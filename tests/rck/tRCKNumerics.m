classdef tRCKNumerics < matlab.unittest.TestCase
    %tRCKNumerics Check the RCK numerical relationships.

    properties ( Access = private )
        Params (1, 1) struct
    end

    methods ( TestMethodSetup )

        function defineParameters( testCase )

            testCase.Params = struct( "alpha", 0.5, "phi", 0.02, ...
                "xi", 0.01, "delta", 0.07, "rho", 0.035, ...
                "theta", 0.01 );

        end % defineParameters

    end % methods ( TestMethodSetup )

    methods ( Test )

        function tCobbDouglasPreservesArrayShape( testCase )

            p = testCase.Params;
            inputs = {[1, 4, 9], [1; 4; 9], [1, 4; 9, 16]};
            for index = 1:numel( inputs )
                k = inputs{index};
                testCase.verifyEqual( RCK_f( k, p ), sqrt( k ), ...
                    "Production must preserve the input array shape." )
                testCase.verifyEqual( RCK_df( k, p ), ...
                    0.5 ./ sqrt( k ), "AbsTol", 1e-14 )
            end

        end % tCobbDouglasPreservesArrayShape

        function tProductionDerivativeMatchesFiniteDifference( testCase )

            p = testCase.Params;
            k = [1, 4, 25];
            step = 1e-5;
            numerical = (RCK_f( k + step, p ) - ...
                RCK_f( k - step, p )) / (2 * step);
            testCase.verifyEqual( RCK_df( k, p ), numerical, ...
                "AbsTol", 1e-9 )

        end % tProductionDerivativeMatchesFiniteDifference

        function tEquationsAreAutonomous( testCase )

            p = testCase.Params;
            state = [25; 2];
            testCase.verifyEqual( RCK_Equations( 0, state, p ), ...
                RCK_Equations( 100, state, p ), ...
                "The autonomous equations must not depend on time." )

        end % tEquationsAreAutonomous

        function tSteadyStateHasZeroDerivatives( testCase )

            p = testCase.Params;
            k = (p.alpha / (p.theta + p.xi + p.delta + ...
                p.rho * p.phi)) ^ (1 / (1 - p.alpha));
            c = RCK_f( k, p ) - (p.phi + p.xi + p.delta) * k;
            testCase.verifyEqual( RCK_Equations( 0, [k; c], p ), ...
                zeros( 2, 1 ), "AbsTol", 1e-12 )

        end % tSteadyStateHasZeroDerivatives

        function tTimeEliminationMatchesDerivativeRatio( testCase )

            p = testCase.Params;
            derivative = RCK_Equations( 0, [25; 2], p );
            testCase.assertGreaterThan( abs( derivative(1) ), 0.1 )
            testCase.verifyEqual( RCK_TimeElim( 25, 2, p ), ...
                derivative(2) / derivative(1), "AbsTol", 1e-12 )

        end % tTimeEliminationMatchesDerivativeRatio

        function tJacobianMatchesFiniteDifference( testCase )

            p = testCase.Params;
            k = 25;
            c = 2;
            step = 1e-5;
            numerical = (RCK_TimeElim( k, c + step, p ) - ...
                RCK_TimeElim( k, c - step, p )) / (2 * step);
            testCase.verifyEqual( RCK_Jacobian( k, c, p ), ...
                numerical, "AbsTol", 1e-8 )

        end % tJacobianMatchesFiniteDifference

        function tJacobianIsFiniteAtZeroConsumption( testCase )

            p = testCase.Params;
            k = 25;
            step = 1e-6;
            numerical = (RCK_TimeElim( k, step, p ) - ...
                RCK_TimeElim( k, -step, p )) / (2 * step);
            jacobian = RCK_Jacobian( k, 0, p );
            testCase.verifyTrue( isfinite( jacobian ), ...
                "The nonsingular Jacobian must be finite at c = 0." )
            testCase.verifyEqual( jacobian, numerical, ...
                "AbsTol", 1e-9 )

        end % tJacobianIsFiniteAtZeroConsumption

    end % methods ( Test )

end % classdef
