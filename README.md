# Getting and Cleaning Data – Course Project

## Project Overview

This project is part of the Getting and Cleaning Data course on Coursera.

The objective is to collect, clean, and prepare the Human Activity Recognition Using Smartphones dataset to create an independent tidy dataset.

## Dataset

The project uses the UCI Human Activity Recognition Using Smartphones dataset.

The original dataset contains measurements collected from 30 subjects performing six different physical activities using smartphone sensors.

Dataset source: [UCI HAR Dataset](https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip)

## Repository Files

- `run_analysis.R`: R script that performs all data cleaning and processing steps.
- `CodeBook.md`: Describes the dataset, variables, and transformations.
- `tidy_data.txt`: Final tidy dataset containing the average of each selected measurement for each subject and activity.

## Data Processing

The `run_analysis.R` script performs the following steps:

1. Merges the training and test datasets into one dataset.
2. Extracts only measurements containing mean and standard deviation values.
3. Uses descriptive activity names to identify the activities.
4. Labels the dataset with descriptive variable names.
5. Creates a second independent tidy dataset containing the average of each measurement for each subject and activity.

## Final Dataset

The final dataset, `tidy_data.txt`, contains:

- 180 observations.
- 68 variables.
- 30 subjects.
- 6 activities.

Each row represents one subject performing one activity, with the average values of the selected measurements.

## How to Run the Analysis

1. Download and extract the original UCI HAR Dataset.
2. Place the extracted `UCI HAR Dataset` folder in the working directory alongside `run_analysis.R`.
3. Open RStudio.
4. Run the following command:

```r
source("run_analysis.R")
```

The script generates the final output file:

`tidy_data.txt`

## Requirements

The script uses base R functions and does not require additional R packages.
