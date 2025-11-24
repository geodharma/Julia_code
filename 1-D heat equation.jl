println("Solving 1-D Heat Equation")
println(" ∂T/∂t = α ∂²T/∂x² ")
#using finite difference scheme

using Plots
 #simulation parameters
 nx = 50    #number of grids
 nt = 200   #number of time steps
 α = 0.01   #diffusivity
 L = 1      #length of domain
 dx = L/(nx-1) #length of grids
 dt = 0.0001
 r = α*dt/dx^2 #Courant number for diffusivity

 println("r = ",r)

 #Inisialisasi suhu
 T = zeros(nx)
 T[Int(nx/2)] = 1 #initial condition pulse in the center

 #for plotting animation
 anim = @animate for n in 1:nt
    # Update with finite difference
    global T 
    Tnew = copy(T)
    for i in 2:nx-1
        Tnew[i] = T[i] + r*(T[i+1] - 2T[i] + T[i-1] )
    end

    T = Tnew

    #Plot current condition
    plot(collect(0:dx:L), T, 
         ylim=(0,1), xlabel="x", ylabel="Temperature",
         title="1D Heat Diffusion", legend=false)
end

#save animation into GIF
gif(anim, "heat_diffusion.gif",fps=20)