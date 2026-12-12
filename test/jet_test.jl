using Test
using GraphsExt
using JET

@testset "jet" begin
    if get(ENV, "GRAPHS_EXT_JET_TEST", "") == "true"
        # The old custom `ReportPass` that ignored "may throw" reports
        # (`UncaughtExceptionReport`) no longer exists in JET. Current JET
        # ignores errors from `throw` calls by default (`ignore_throws = true`),
        # which is the same behavior. We restrict reports to this package.
        rep = report_package(
            GraphsExt;
            target_modules = (GraphsExt,),
        )
        @show rep
        @test length(JET.get_reports(rep)) == 0
    end
end # testset
