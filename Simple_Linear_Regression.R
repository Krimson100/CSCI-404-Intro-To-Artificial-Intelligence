#get some dummy dataset
cars <- mtcars

#scatter plot on training data
scatter.smooth(x=cars$mpg, y=cars$disp, main='SpeedVSdistance')

#Calculate correlation value between mpg and disp
cor(cars$mpg, cars$disp)

#Split training and testing data for regression
training_data <- cars [1:16,]
test_data <- cars [17:32,]

#Build a regression model
#lm = "Linear Model"
regression_result <- lm(mpg ~ disp, data=training_data)

#Predict regression function on test data
prediction_result <- predict(regression_result, test_data)

#Results of prediction
actual_prediction_values <- data.frame(cbind(actuals=training_data$mpg, predicteds=prediction_result))