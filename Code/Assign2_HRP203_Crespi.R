##################################################################################################################
### Shelby Crespi 
### HRP 203 - Assignment 2 - 27 April 2026 

#importing cohort data containing 500 observations and variables: smoke, female, age, cardiac, and cost
cohort=read.csv("/Users/shelbycrespi/Documents/GitHub/Assignment2/Data-for-analysis/cohort_for_analysis.csv")
summary(cohort)
    #smoke, female, and cardiac are binary variables
    #age and cost are continuous variables

#CREATE TABLE DESCRIBING VARIABLES
install.packages("table1")
library(table1)
library(ggplot2)

    #Make the binary variables factors (smoke, female, cardiac)
cohort$smoke <- factor(cohort$smoke, levels = c(0,1), labels = c("Nonsmoker", "Smoker"))
cohort$female <- factor(cohort$female, levels = c(0,1), labels = c("Male", "Female"))
cohort$cardiac <- factor(cohort$cardiac, levels = c(0,1), labels = c("No Cardiac Event", "Cardiac Event"))

    #MAKE TABLE 1
table1(~smoke + female + age + cardiac + cost, data=cohort)

#PREDICTION ALGORITHM (e.g., glm() function, caret package, etc 

    #Crude model
model0 <- glm(cost ~ cardiac, data=cohort, family=gaussian())
summary(model0)
    #Cardiac events as a predictor of cost controlling for sex, age, and smoking status)
model1 <- glm(cost ~ cardiac + female +  age + smoke, data=cohort, family=gaussian())
summary(model1)

#FIGURE

    #Histogram of Costs
hist(cohort$cost)

    #Histogram of Costs Split out by Cardiac Event
ggplot(cohort, aes(x = cost, fill = cardiac)) +
geom_histogram(position = "stack", binwidth = 100) +
labs(title = "Histogram of Costs by Cardiac Event", x = "Costs", y = "Count")

### I did not use Generative AI to complete this assignment. 
##################################################################################################################