# mlb-win-prediction
# MLB Win Prediction Model

A baseball analytics and machine learning project focused on predicting MLB team wins using statistical modeling in R. Can season wins be predicted by previous season performance?

---

# Project Goals

## Primary Goal

Build a multiple linear regression model that predicts MLB team wins using offensive, pitching, and defensive statistics.

---

# Initial Model Plan

## Version 1 — Basic Multiple Linear Regression

Target Variable:

* Team Wins

Predictor Variables:

* Previous Season Team Win Total
* Run Differential
* OPS
* ERA
* Bullpen ERA
* Fielding Run Value Above Average

Initial Model:

```r
model_1 <- lm(wins ~ run_differential + ops + era + fip, data = team_data)
```

Goals:

* Learn the workflow for regression modeling in R
* Understand coefficients and statistical significance
* Evaluate model accuracy using R-squared and RMSE
* Create visualizations and residual plots

# Data Sources

?

---
