using Pkg
Pkg.activate("/home/bliu/Documents/Classwork/Spring2026")
#Pkg.add("LowerTriangular")
#using LowerTriangular
using LinearAlgebra, CSV, DataFrames
n = 5
# Create a matrix of ones, make it lower triangular, 
# then scale each row i by 1/i
lowerPartialMeans = (LowerTriangular(ones(n, n)) ./ (1:n))'[:,1:n-1]
upperPartialsMeans = (UpperTriangular(ones(n, n)) ./ (n:-1:1))'[:,2:n]

#display(LowerTriangular(ones(n, n))[:,1:n-1])
#upperHalf = UpperTriangular(ones(n, n))
display(lowerPartialMeans)
display(upperPartialsMeans)
#display(LowerTriangular(ones(5,4)))

# 'skipto' starts reading at the header row
# 'delim' is likely a space or tab; 'ignorerepeated=true' handles multiple spaces
df = CSV.read("/home/bliu/Documents/Classwork/Spring2026/MathStats/project/Danube.txt", DataFrame; 
             delim='\t',         
              skipto=16,         
              footerskip = 4,
              normalizenames=true 
              )