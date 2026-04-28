# HRP203 Assignment 2: Cohort Data Analysis
## Lauren Kim

## Overview
For this project, I analyzed the provided simulated cohort data using R. I then created a logistic regression model to examine various predictors of cardiac disease.

## Methods
The **predictor variables** included in the dataset were age, smoking status, and sex. For the **outcome variable**, I used cardiac disease, rather than cost, which was also an option. After running the regression using `glm()`, I created a bar plot and tables with the descriptive statistics. The bar chart shows the proportion of cardiac disease by smoking status, and I saved a copy of it to my repo.

## Results
Results from the regression showed that increasing age was associated with a higher likelihood of cardiac disease (**p = 0.0307**). Smoking had a strong positive association with cardiac disease (**p < 2e-16**). And being of the female sex was associated with a lower likelihood of cardiac disease (**p < 2e-16**).

## AI Statement
**I attest that I did not use generative AI technology to complete any portion of this assignment.**