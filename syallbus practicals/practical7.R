student <-read.csv("C:/Users/keyur/Documents/big-data practicals/syallbus practicals/student.csv")
print(student)
student$normalized_marks<-(student$Marks-min(student$Marks))/(max(student$Marks-min(student$Marks)))
print(student)
plot(student$Rollno,
     student$normalized_marks,
     xlab = "Roll Number",
     ylab = "Normalized Marks",
     xlim = c(100,105),
     ylim = c(0,1),
     col="blue",
     pch="19",
     type="l",
     main="normalized student marks",
)
print(plot(student))