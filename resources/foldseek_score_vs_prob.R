library(cowplot)
library(ggplot2)

gamma_pdf <- function(alpha, beta, x) {
     return(exp(alpha * log(beta) + (alpha-1) * log(x) + (-beta * x) - lgamma(alpha)))
}
prob <- function(score) {
     p_tp <- (0.8279 * gamma_pdf(1.8123, 1/46.0042, score) + 0.1721 * gamma_pdf(1.0057, 1/563.5014, score)) * 0.1023
     p_fp <- (0.34 * gamma_pdf(4.9259, 1/4.745, score) + 0.66 * gamma_pdf(9.4834, 1/1.3136, score)) * 0.8977
     ifelse(score >= 100, 1.0, ifelse(score <= 10, 0.0, 1 / (1 + (p_fp / p_tp)))) * 100
}

ggplot(data.frame(x = seq(0, 100)), aes(x)) +
    geom_function(fun = prob, colour = "red", size=2) +
    xlab("Score") + ylab("Probability") + ggtitle("Score vs. probability") +
    coord_fixed() +
    theme_cowplot()

ggsave("foldseek_score_vs_prob_light.png", bg = NULL, width = unit(4, "cm"), height = unit(4, "cm"))
ggsave("foldseek_score_vs_prob_dark.png", last_plot() +
           theme(
               axis.line = element_line(color="white"),
               axis.ticks = element_line(color="white"),
               text = element_text(color="white"),
               axis.text = element_text(color="white")
           ), bg = NULL, width = unit(4, "cm"), height = unit(4, "cm"))

