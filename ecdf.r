library(ggplot2)

enterprise_oss_exposure <- read.csv("~/Downloads/enterprise_oss_exposure_2022.csv")

# Calculate shares
kev <- enterprise_oss_exposure$n_products_kev / enterprise_oss_exposure$n_oss_products
edb <- enterprise_oss_exposure$n_products_edb / enterprise_oss_exposure$n_oss_products
malicious <- enterprise_oss_exposure$n_oss_products_malicious / enterprise_oss_exposure$n_oss_products

plot(ecdf(enterprise_oss_exposure$n_oss_products_malicious))


# Unify enterprise_oss_exposure data
cdf_data <- rbind(
  data.frame(share = kev, metric = "KEV"),
  data.frame(share = edb, metric = "ExploitDB"),
  data.frame(share = malicious, metric = "Malicious OSS")
)


# Draw the CDF
ggplot(cdf_data, aes(x = share, color = metric)) +
  stat_ecdf() +
  scale_x_continuous(
    labels = scales::label_percent(accuracy = 1)
  ) +
  scale_y_continuous(
    labels = scales::label_percent(accuracy = 1)
  ) +
  labs(
    x = "Share of OSS products affected",
    y = "Cumulative share of enterprises",
    color = NULL
  ) +
  theme_minimal()


ggsave(
  "~/Downloads/cdf_oss.pdf",
  plot = grafico,
  width = 8,
  height = 3
)
