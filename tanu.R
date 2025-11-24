It seems the confusion arose because the previous code only **created** the filtered data frames in your R environment but did not **print** them to the screen. In R, if you don't explicitly ask for output, you get none.

The following code includes `cat()`, `head()`, and `summary()` commands to display the results of each filtering step, so you can see the output immediately. This is the complete code you need to load the data and view the filtered subsets.

```r
# Load required libraries
library(dplyr)
library(readr)

# Load the data file
customers <- read_csv("Mall_Customers.csv")

cat("--- Original Data Structure ---\n")
print(head(customers))
cat("\n")

# ======================================================================
# Method 1: Using subset() (Base R)
# ======================================================================

# Example 1: Single Condition (High Spenders)
high_spenders_subset <- subset(customers, `Spending Score (1-100)` > 70)

cat("--- 1. High Spenders (Spending Score > 70) ---\n")
cat("Number of high-spending customers:", nrow(high_spenders_subset), "\n")
print(head(high_spenders_subset))
cat("\n")

# Example 2: Multiple Conditions (AND) (High Income & High Spend)
high_income_high_spend_subset <- subset(customers, `Annual Income (k$)` > 80 & `Spending Score (1-100)` > 70)

cat("--- 2. High Income AND High Spend ---\n")
cat("Number of high-income, high-spending customers:", nrow(high_income_high_spend_subset), "\n")
print(head(high_income_high_spend_subset))
cat("\n")

# Example 3: Multiple Conditions (OR) (Young or Male)
young_or_male_subset <- subset(customers, Genre == 'Male' | Age < 20)

cat("--- 3. Young OR Male Customers ---\n")
cat("Number of young or male customers:", nrow(young_or_male_subset), "\n")
print(head(young_or_male_subset))
cat("\n")


# ======================================================================
# Method 2: Using filter() (Tidyverse/dplyr)
# ======================================================================

# Example 1: Single Condition (High Annual Income)
high_income_filter <- customers |>
  filter(`Annual Income (k$)` > 80)

cat("--- 4. High Annual Income (> $80k) ---\n")
cat("Number of customers with high Annual Income:", nrow(high_income_filter), "\n")
summary(high_income_filter$`Annual Income (k$)`)
cat("\n")

# Example 2: Multiple Conditions (Comma-Separated/AND) (Low Spend Female)
low_spend_female_filter <- customers |>
  filter(Genre == 'Female', `Spending Score (1-100)` < 30)

cat("--- 5. Low Spending Female Customers ---\n")
cat("Number of low-spending female customers:", nrow(low_spend_female_filter), "\n")
print(head(low_spend_female_filter))
cat("\n")

# Example 3: Checking for Values in a Set (%in%) (Target Ages)
target_age_filter <- customers |>
  filter(Age %in% c(25, 30, 35))

cat("--- 6. Customers with Age 25, 30, or 35 ---\n")
cat("Number of customers with target age:", nrow(target_age_filter), "\n")
print(table(target_age_filter$Age))
cat("\n")
```