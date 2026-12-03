# Q1: PPS Sampling

Y <- c(23, 56, 45, 46, 87,
       75, 77, 41, 40, 65)

W <- c(0.2, 0.3, 0.5, 0.4, 0.8,
       0.9, 0.7, 0.5, 0.2, 0.1)

# Calculate probabilities
P <- W / sum(W)

cat("Probabilities:\n")
print(P)

# With replacement
set.seed(42)

sample1 <- sample(
  Y, size = 20,
  replace = TRUE,
  prob = W
)

cat("\nSample with replacement:\n")
print(sample1)

# Without replacement
set.seed(42)

remaining <- 1:length(Y)
sample2 <- c()

for(i in 1:8) {

  prob <- W[remaining] / sum(W[remaining])

  selected <- sample(
    remaining, size = 1,
    prob = prob
  )

  sample2 <- c(sample2, Y[selected])

  remaining <- remaining[remaining != selected]
}

cat("\nSample without replacement:\n")
print(sample2)