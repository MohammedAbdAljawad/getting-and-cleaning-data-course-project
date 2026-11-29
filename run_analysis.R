# ============================================================
# Getting and Cleaning Data - Course Project
# UCI Human Activity Recognition Using Smartphones Dataset
# ============================================================

# 1. Download and extract the dataset if necessary

url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"

zip_file <- "UCI_HAR_Dataset.zip"
data_dir <- "UCI HAR Dataset"

if (!dir.exists(data_dir)) {
  if (!file.exists(zip_file)) {
    download.file(url, destfile = zip_file, mode = "wb")
  }
  unzip(zip_file)
}

# 2. Read feature names and select mean and standard deviation measurements

features <- read.table(
  file.path(data_dir, "features.txt"),
  col.names = c("feature_id", "feature_name"),
  stringsAsFactors = FALSE
)

selected_columns <- grep(
  "-(mean|std)\\(\\)",
  features$feature_name
)

# 3. Read activity labels

activity_labels <- read.table(
  file.path(data_dir, "activity_labels.txt"),
  col.names = c("activity_id", "activity"),
  stringsAsFactors = FALSE
)

# 4. Read training data

X_train <- read.table(
  file.path(data_dir, "train", "X_train.txt")
)

y_train <- read.table(
  file.path(data_dir, "train", "y_train.txt")
)

subject_train <- read.table(
  file.path(data_dir, "train", "subject_train.txt")
)

# 5. Read test data

X_test <- read.table(
  file.path(data_dir, "test", "X_test.txt")
)

y_test <- read.table(
  file.path(data_dir, "test", "y_test.txt")
)

subject_test <- read.table(
  file.path(data_dir, "test", "subject_test.txt")
)

# 6. Assign descriptive variable names

names(X_train) <- features$feature_name
names(X_test) <- features$feature_name

# 7. Extract subject, activity, and selected measurements

train_data <- data.frame(
  subject = subject_train[[1]],
  activity = y_train[[1]],
  X_train[, selected_columns, drop = FALSE],
  check.names = FALSE
)

test_data <- data.frame(
  subject = subject_test[[1]],
  activity = y_test[[1]],
  X_test[, selected_columns, drop = FALSE],
  check.names = FALSE
)

# 8. Merge training and test datasets

combined_data <- rbind(train_data, test_data)

# 9. Replace activity codes with descriptive activity names

combined_data$activity <- factor(
  combined_data$activity,
  levels = activity_labels$activity_id,
  labels = activity_labels$activity
)

# 10. Create an independent tidy dataset with the average
# of each measurement for each subject and activity

tidy_data <- aggregate(
  . ~ subject + activity,
  data = combined_data,
  FUN = mean
)

# 11. Save the final tidy dataset

write.table(
  tidy_data,
  file = "tidy_data.txt",
  row.names = FALSE
)

# 12. Verify the results

stopifnot(nrow(combined_data) == 10299)
stopifnot(ncol(combined_data) == 68)
stopifnot(nrow(tidy_data) == 180)
stopifnot(ncol(tidy_data) == 68)

cat("Project completed successfully!\n")
cat("Combined dataset:", dim(combined_data), "\n")
cat("Final tidy dataset:", dim(tidy_data), "\n")
cat("Output file: tidy_data.txt\n")

# Reproducible generation is also automated through GitHub Actions.
