lambdaA <- 1.6
lambdaM <- 1.3
ranges <- 0:5
n <- length(ranges)

pA <- dpois(ranges, lambdaA)
pM <- dpois(ranges, lambdaM)

tab <- matrix(0, nrow = length(ranges), ncol = length(ranges))
for (i in seq_along(ranges)) {
  for (j in seq_along(ranges)) {
    tab[i, j] <- rev(pM)[i] * pA[j]
  }
}
rownames(tab) <- paste0("Arsenal_", rev(ranges))
colnames(tab) <- paste0("ManU_", ranges)

print(round(tab, 3))

p_winA <- 0
p_draw <- 0

for (i in seq_along(ranges)) {
  M <- rev(ranges)[i] 
  for (j in seq_along(ranges)) {
    A <- ranges[j]     
    
    if (A > M) {
      p_winA <- p_winA + tab[i, j]
    }
    
    if (A == M) {
      p_draw <- p_draw + tab[i, j]
    }
  }
}

p_00 <- tab["Arsenal_0", "ManU_0"]
p_tail <- 1 - sum(tab)


cat("\nResults:\n")
cat("P{Arsenal wins}:", round(p_winA, 4), "\n")
cat("P{Draw}:", round(p_draw, 4), "\n")
cat("P{0–0 draw}:", round(p_00, 4), "\n")
cat("Truncation error:", round(p_tail, 6), "\n")
