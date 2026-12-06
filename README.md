# analysis_dataset
# Neural Network – MNIST Handwritten Digit Classification

## Overview

This project was completed as a homework assignment for my
Master's in Data Science coursework. The objective is to
develop, train, and evaluate neural network models for
handwritten digit classification using R.

## Dataset

The project uses the MNIST dataset, which contains grayscale
images of handwritten digits ranging from 0 to 9.

A subset of 5,000 observations was used to reduce
computational time.

- Training dataset: 3,500 observations (70%)
- Testing dataset: 1,500 observations (30%)

## Project Workflow

1. Import and explore the MNIST dataset.
2. Split the data into training and testing sets.
3. Normalize pixel values from 0–255 to 0–1.
4. Convert target labels into categorical factors.
5. Train three neural network models using different
   hyperparameter configurations.
6. Record model training times.
7. Generate predictions using the testing dataset.
8. Create confusion matrices and calculate classification
   accuracy.
9. Compare model performance and computational efficiency.

## Model Configurations

| Model | Hidden Units | Max Iterations | Training Time |
|---|---:|---:|---:|
| Model 1 | 10 | 100 | 52.77 seconds |
| Model 2 | 15 | 100 | 100.99 seconds |
| Model 3 | 15 | 150 | 149.56 seconds |

## Model Evaluation

Each neural network was evaluated using:

- Classification accuracy
- Confusion matrices
- Computational training time

The models were compared to examine the relationship
between neural network complexity, classification
performance, and computational efficiency.

## Challenges Encountered

The primary challenge was determining the appropriate
number of hidden units and training iterations while
balancing model accuracy and computational time.

Increasing model complexity required additional training
time, making hyperparameter selection an important part
of the modeling process.

## Tools and Technologies

- R
- RStudio
- nnet
- Artificial Neural Networks
- Supervised Machine Learning
- Multiclass Classification

## Files

- `NeuralNetSubmission.R` - R script containing data
  preprocessing, model training, and evaluation.
- `mnist_test.csv` - MNIST handwritten digit dataset.

## How to Run

1. Install R and the required package:

   ```r
   install.packages("nnet")
   ```

2. Place the dataset in the working directory.
3. Run the `NeuralNetSubmission.R` script.

## Conclusion

This assignment demonstrates the implementation of
artificial neural networks for multiclass classification,
including data preprocessing, hyperparameter tuning,
model evaluation, and computational performance analysis.

## Author

Kendall Niles

Master's in Data Science | Graduate Coursework
