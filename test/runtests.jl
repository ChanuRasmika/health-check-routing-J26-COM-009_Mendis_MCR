using Test

@testset "Package loads" begin
    @test (@eval using HealthCheckRouting; isdefined(@__MODULE__, :HealthCheckRouting))
end
