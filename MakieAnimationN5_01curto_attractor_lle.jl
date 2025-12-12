using GLMakie,  LinearAlgebra, StaticArrays # load packages
Base.@kwdef mutable struct Ratenet2 # define structure of rate net
    dt::Float64 = .02
    pSz::Float64 = 1.0e-5
    normdz::Float64 = .0
    J::Matrix{Float64} = -[0 6 6 6 3; 3 0 3 6 6; 6 6 0 6 3; 3 6 3 0 6; 6 3 6 3 0]./4 # define coupling matrix
    du::Vector{Float64} = zeros(5) # initialize unperturbed du
    duP::Vector{Float64} = zeros(5) # initialize perturbed du
    Δu::Vector{Float64} = zeros(5) # initialize perturbation vector
    u::Vector{Float64} =  [.3650411, .2679020, .000405919, .0041884, .282477] # initialize state
    uP::Vector{Float64} = u + pSz*ones(5) # initialize perturbed network state
end

function step!(l::Ratenet2) # function that evolves network state and perturbed network state
    l.du .= -l.u .+ max.(l.J * l.u .+ 1.0, .0) # evolve network state
    l.duP .= -l.uP .+ max.(l.J * l.uP .+ 1.0, .0) # evolve perturbed network state
    l.u .+= l.dt .* l.du # update network state
    l.uP .+= l.dt .* l.duP # update evolved network state
    l.Δu .= l.uP .- l.u # calculate perturbation vector
    l.normdz = norm(l.Δu) # calculate norm of perturbation vector
    l.uP .= l.u .+ l.Δu .* (l.pSz / l.normdz) # resize perturbed network state
    return Point3f(l.u[1], l.u[2], l.u[5]), log(l.normdz / l.pSz) / l.dt # return state of neuron 1, 2 and 5.
end
attractor = Ratenet2() # initialize network
points = Observable(Point3f[]) # initialize 3D points
colors = Observable(Float64[]) # initialize color (vector of local Lyapunov exponents)
set_theme!(theme_dark()) # make background dark
fig, ax, l = lines(points, color = colors, colormap = :RdBu, colorrange =(-.4, .4), transparency = true, axis = (; type = Axis3, protrusions = (0, 0, 0, 0),viewmode = :fit, limits = (.0, .63, .0, .63, .0, .63))) # initialize figure, axis and line
cb = Colorbar(fig, l, label = L"Local Lyapunov exponent $\lambda_1^{local}$", width = 25, height = Relative(.5),) # define colorbar
fig[1, 2] = cb
fig[1, 1] = ax
frames = 360
record(fig, "curtoAttractorLily.mp4", 1:frames) do frame # animation loop
    for i in 1:10ceil(Int,min(frame,250)^2/100)
        point,color = step!(attractor) # make a simulation step
        push!(points[], point)
        push!(colors[], color)
    end
    @show frame
    l.alpha =  1.0 - .5*(frame / frames) # set transparency
    l.linewidth =  1.0 - .9*(frame / frames) # set line width
    ax.azimuth[] = .7pi + 2pi*frame/frames # set the view angle of the axis
    notify(points); notify(colors) # tell points and colors that their value has been updated
end
