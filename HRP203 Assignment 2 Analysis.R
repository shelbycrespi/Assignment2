# Lauren Kim
# HRP203 Assignment 2
# Deadline: April 28th, 2026

data <- read.csv("raw-data/cohort.csv")

# Prediction Algorithm
model <- glm(cardiac ~ age + smoke + female, data = data, family = binomial)
  ## left side (cardiac) = what i'm predicting
  ## right side = predictors
  ## family = binomial means this is a binary outcome (yes/no) therefore reqs logistic regression
summary(model)
  # outputs: 
    # age = positive (but small number), p = 0.03 -- older individuals have higher likelihood of cardiac disease
    # smoke = positive, p < 2e-16 -- smoking is strongly associated with higher likelihood of cardiac disease (risk factor)
    # female = negative, p < 2e-16 -- females have lower likelihood of cardiac disease compared to males (protective effect)

# Tables
summary(data)
table(data$smoke)
table(data$female)
table(data$cardiac)

# Figure (Bar Chart)
library(ggplot2)
ggplot(data, aes(x = factor(smoke, labels = c("No", "Yes")), fill = factor(cardiac, labels = c("No", "Yes")))) +
  geom_bar(position = "fill") + 
  labs(
    x = "Smoking Status",
    y = "Proportion",
    fill = "Cardiac Disease",
    title = "Proportion of Cardiac Disease by Smoking Status",
    subtitle = paste("n =", nrow(data))
  ) +
  scale_fill_brewer(palette = "Set1") + # nicer color scheme
  theme(
    plot.title = element_text(hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5)
  )
ggsave("cardiac_smoking_plot.png") # save to repo