# Inside the project directory, create the following subfolders using R code:
# raw_data, clean_data, scripts, results or Tasks, plots etc

dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("results")
dir.create("plots")


# 3. Download "patient_info.csv" dataset from GitHub repository

# load the dataset into your R environment

data <- read.csv(file.choose())
View(data)
str(data)

# Convert 'diagnosis' column to factor
data$diagnosis_fac <- as.factor(data$diagnosis)
str(data)
# Reorder factor levels manually
data$diagnosis_fac <- factor(data$diagnosis_fac, 
                          levels = c("Cancer", "Normal"))
levels(data$diagnosis_fac)


# Convert character/factor to numeric using factor() function
# Example # 0 = Cancer, 1 = Normal

data$diagnosis_num <- factor(data$diagnosis_fac,
                          levels = c("Cancer", "Normal"),
                          labels = c(0, 1)) 
data$diagnosis <- NULL

# Convert 'gender' to factor
data$gender_fac <- as.factor(data$gender)
str(data)


# Convert factor to numeric using ifelse statement (Female = 1, Male = 0)
data$gender_num <- ifelse(data$gender_fac == "Female", 1, 0)
class(data$gender_num)

# Convert numeric gender code to factor
data$gender_num <- as.factor(data$gender_num)
class(data$gender_num)

# Create a new variable for smoking status as a binary factor:
data$smoking_status <- as.factor(data$smoker)
str(data)

# 1 for "Yes", 0 for "No"
data$smoking_num <- ifelse(data$smoking_status == "No", 1, 0)
class(data$smoking_num)

data$smoking_num <- factor(data$smoking_status,
                             levels = c("Yes", "No"),
                             labels = c(1, 0)) 

# Save file  as CSV in results folder
write.csv(data, file = "clean_data/patient_info_clean.csv")
View(data)
# Upload "class_Ib" R script into your GitHub repository
# Save your R workspace with name "YourName_Class_Ib_Assignment.RData" and upload the saved .RData file in the assignment submission form.


save.image(file = "Ezirimdaniel_Class_Ib_Assignment.RData")

load("Ezirimdaniel_Class_Ib_Assignment.RData")
