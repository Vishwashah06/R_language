rollno <- c(1,2,3,4,5,6)
name <- c("vishwa","hetvi","himani","krishna","rudra","fenil")
marks <-c(70,60,50,65,70,49)
student_data <- data.frame(rollno,name,marks)
print(student_data)

students <- student_data
students$result <- ifelse(students$marks>=50,"pass","False")

print(students)