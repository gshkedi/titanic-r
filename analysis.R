library(ggplot2)
df = read.csv("titanic.csv")
print(nrow(df))
print(mean(df$Age, na.rm = TRUE))
p = ggplot(data = df, mapping = aes(x = Age)) +
    geom_histogram() +
    labs(title = "Age of passengers", x = "Age", y = "Count")
ggsave(filename = "age_hist.png", plot = p, width = 6, height = 4)
