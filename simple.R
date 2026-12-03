install.packages("lpSolve")

library(lpSolve)

# Objective function
objective <- c(11, 16, 15)

# Constraint matrix
constraints <- matrix(c(
  1, 2, 1.5,
  0.67, 0.67, 1,
  0.5, 0.5, 0.3
), nrow = 3, byrow = TRUE)

# RHS values
rhs <- c(12000, 4600, 2400)

# Constraint directions
directions <- c("<=", "<=", "<=")

# Solve using Simplex
result <- lp(
  direction = "max",
  objective.in = objective,
  const.mat = constraints,
  const.dir = directions,
  const.rhs = rhs
)

cat("Optimal Solution:\n")

print(result$solution)

cat("\nMaximum Z:\n")
print(result$objval)



##############################################

# Q5: Simplex Method

library(lpSolve)

# Objective function
objective <- c(1000, 1000, 1000, 1000)

# Constraint matrix
constraints <- matrix(c(
  -2000, 8000, 0, 10000,
  5000, 2000, 0, 0,
  3000, -5000, 10000, -2000
), nrow = 3, byrow = TRUE)

# RHS values
rhs <- c(100000, 200000, 50000)

# Constraint directions
directions <- c("<=", "<=", "<=")

# Solve using Simplex
result <- lp(
  direction = "max",
  objective.in = objective,
  const.mat = constraints,
  const.dir = directions,
  const.rhs = rhs
)

cat("Optimal Solution:\n")

print(result$solution)

cat("\nMaximum Z:\n")
print(result$objval)