install.packages("pwr")
library(pwr)

result <- pwr.t.test(
  d = 0.6,
  sig.level = 0.01,
  power = 0.75,
  type = "one.sample",
  alternative = "two.sided"
)

print(result)

cat("Required sample size:", ceiling(result$n))

#############################

library(pwr)

result <- pwr.t.test(
  d = 0.52,
  sig.level = 0.01,
  power = 0.985,
  type = "two.sample",
  alternative = "two.sided"
)

print(result)

n <- ceiling(result$n)

cat("Sample size for group 1:", n, "\n")
cat("Sample size for group 2:", n, "\n")
cat("Total sample size:", 2 * n)

#############ANOVA 

library(pwr)

result <- pwr.anova.test(
  k = 3,
  f = 0.648,
  sig.level = 0.05,
  power = 0.985
)

print(result)

n <- ceiling(result$n)

cat("Number of groups:", 3, "\n")
cat("Sample size per group:", n, "\n")
cat("Total sample size:", n * 3)


#############



library(pwr)

result <- pwr.t.test(
  d = 0.6,
  sig.level = 0.01,
  power = 0.75,
  type = "one.sample",
  alternative = "two.sided"
)

print(result)

cat("Required sample size:", ceiling(result$n))


