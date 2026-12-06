#Neural Network
library(nnet)

###################
######STEP 1#######
###################
#Pre-processing
# Load the dataset (5000 rows) and split it into training and testing sets (e.g., 70/30 split)
# Optionally, sample a smaller subset (e.g., 5,000 observations) to reduce computation time
num_data <- read.csv("mnist_test.csv", nrows =5000)
str(num_data)
#split data
num_train <- num_data[1:3500, ]
num_test <- num_data[3501:5000, ]

# Normalize the pixel values (scale 0–255 to 0–1)
num_train[, -1] <- num_train[, -1] / 255
num_test[, -1]  <- num_test[, -1] / 255

#turning it to factors
num_train$label <- as.factor(num_train$label)
num_test$label <- as.factor(num_test$label)


###################
######STEP 2#######
###################
#Train a Neural Network
# Use either nnet::nnet() or keras::keras_model_sequential()
# Train the neural network and record training time
train_time1 <- system.time({
  
  num_model <- nnet(
    label ~ .,
    data = num_train,
    size = 10,          # Number of hidden units
    maxit = 100,        # Number of training iterations
    MaxNWts = 100000,   # Increase max weights
    trace = TRUE
  )
})
train_time1

train_time2 <- system.time({
  
  num_model2 <- nnet(
    label ~ .,
    data = num_train,
    size = 15,          # Number of hidden units
    maxit = 100,        # Number of training iterations
    MaxNWts = 100000,   # Increase max weights
    trace = TRUE
  )
})
train_time2

train_time3 <- system.time({
  
  num_model3 <- nnet(
    label ~ .,
    data = num_train,
    size = 15,          # Number of hidden units
    maxit = 150,        # Number of training iterations
    MaxNWts = 100000,   # Increase max weights
    trace = TRUE
  )
})
train_time3



###################
######STEP 3#######
###################
# Step 3: Evaluate the Model

#model1 test
num_pred1 <- predict(
  num_model,
  newdata = num_test,
  type = "class"
)
# Confusion matrix
table(
  Actual = num_test$label,
  Predicted = num_pred1
)
# Test accuracy
accuracy1 <- mean(num_pred1 == num_test$label)
accuracy1


#model 2 test
num_pred2 <- predict(
  num_model2,
  newdata = num_test,
  type = "class"
)
# Confusion matrix
table(
  Actual = num_test$label,
  Predicted = num_pred2
)
accuracy2 <- mean(num_pred2 == num_test$label)
accuracy2


#model 3 test
num_pred3 <- predict(
  num_model3,
  newdata = num_test,
  type = "class"
)
# Confusion matrix
table(
  Actual = num_test$label,
  Predicted = num_pred3
)
# Test accuracy
accuracy3 <- mean(num_pred3 == num_test$label)
accuracy3

#results
cat("Model 1: 10 hidden units, 100 iterations, 52.77 seconds to train, Accuracy =", accuracy1, "\n")
cat("Model 2: 15 hidden units, 100 iterations, 100.99 seconds to train, Accuracy =", accuracy2, "\n")
cat("Model 3: 15 hidden units, 150 iterations, 149.56 seconds to train, Accuracy =", accuracy3, "\n")
cat("Challenges encountered: The biggest challenge was finding the sweet spot for the number of hidden
    units and training iterations. It took a long time to run each model, review the results, and then tweak the settings before running it again.")
