using Pkg
Pkg.activate(".")

"""
    gaussianKernel(inputs, estimates, h)

The Gaussian kernel function used for colculating weights of points according to the Gaussian kernel function.

# Arguments
- `inputs`: A row or matrix of sample points. This is column major, so N columns of D dimensional sample points.
- `estimates`: The points where the sample points need a kernel weight assigned. n columns of D dimensional points.
- `h`: the smoothing parameter for the kernel function

# Returns
- The result of `N by n` kernel weights.
"""
function gaussianKernel(inputs::AbstractVecOrMat, estimates::AbstractVecOrMat, h::AbstractFloat)
    returnValue = zeros(size(inputs,1), size(estimates,1))
    inputs = inputs'
    estimates = estimates'
    print(inputs)
    for i in 1:size(estimates, 2)
        col = estimates[:,i]
        print(col)
        d2 = exp.(-norm.(eachcol(inputs .- col)).^2/(2h^2))
        returnValue[:, i] = d2
    end
    return returnValue
end

"""
    kernelDensityEstimation(inputs, estimates, h)

The Gaussian kernel function used for colculating weights of points according to the Gaussian kernel function.

# Arguments
- `inputs`: A row or matrix of sample points. This is column major, so N columns of D dimensional sample points.
- `estimates`: The points where the sample points need a kernel weight assigned. n columns of D dimensional points.
- `h`: the smoothing parameter for the kernel function

# Returns
- The result of `1 by n` of density estimates.
"""
function kernelDensityEstimation(inputs::AbstractVecOrMat, estimates::AbstractVecOrMat, h::AbstractFloat, kernelFunction::Function)
    return 1/(size(inputs,2) * h)*sum(kernelFunction(inputs, estimates, h), 2)
end


