library(openxlsx)
personal <- data.frame(
  Emp_id = c(101,102,103,104,105),
  Name = c("Rahul","Aaryan","Shivam","Prince","Ajay"),
  Age = c(25,28,30,20,35),
  Joining_Year=c(2020,2029,2028,2026,2024)
)

print(personal)
write.csv(personal,
          "C:/Users/keyur/Documents/big-data practicals/syallbus practicals/personal.csv",
          row.names = FALSE)

print("personal Details File created")
print(personal)

#save personal details to excel
write.xlsx(personal,
           "C:/Users/keyur/Documents/big-data practicals/syallbus practicals/personal.xlsx",
           overwrite = TRUE)
print("Personal Details Excel File Created")

#create official details
official<-data.frame(
  Emp_id=c(101,102,103,104,105),
  Department=c("IT","HR","Finance","IT","Marketing"),
  Salary=c(30000,35000,45000,32000,50000),
  Increment=c(12,8,15,5,18)
)

print(official)

#save official details to excel
write.xlsx(official,
           "C:/Users/keyur/Documents/big-data practicals/syallbus practicals/official.xlsx",
           overwrite = TRUE)
print("official details excel file created")
personal<-read.xlsx("C:/Users/keyur/Documents/big-data practicals/syallbus practicals/personal.xlsx")
official<-read.xlsx("C:/Users/keyur/Documents/big-data practicals/syallbus practicals/official.xlsx")

#merge both files with help of merge()
employee<-merge(personal,official,by="Emp_id")

#calculate Experience
employee$Experience<-2026-employee$Joining_Year
employee$Promotion<-ifelse(
employee$Experience>=5,
  "Yes",
  "No"
)
print(employee)

#save final result
write.xlsx(employee,
           "C:/Users/keyur/Documents/big-data practicals/syallbus practicals/employee_promotion.xlsx",
           overwrite = TRUE)
print("Promotion Prediction Excel File Created Successfully")