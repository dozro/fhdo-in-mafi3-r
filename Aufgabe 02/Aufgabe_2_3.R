Birne <- c(1159, 2578, 673, 1781, 562, 3924, 2187, 208,
           6395, 48, 413, 1130, 595, 221, 626)
Birne
sort(Birne)
summary(Birne)

# Inverse of empirical distribution function
quantile(Birne, type=1)
# Similar to Type 1 but with averaging at discontinuities
quantile(Birne, type=2)
# Linear interpolation of the empirical CDF
quantile(Birne, type=4)
# Approximately median-unbiased regardless of the distribution
quantile(Birne, type=8)
# Approximately unbiased for the expected order statistics if the data is normally distributed
quantile(Birne, type=9)

boxplot(Birne)
hist(Birne, freq = F)
plot.ecdf(Birne)
