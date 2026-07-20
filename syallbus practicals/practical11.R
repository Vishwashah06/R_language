library(openxlsx)
patient<-data.frame(
  patient_id=c(101,102,103,104,105),
  Name=c("Vishwa","Hetvi","Himani","Krishna","Rudra"),
  Age=c(25,40,35,50,48),
  Weight=c(68,85,72,90,60),
  Height=c(1.70,1.60,1.75,1.65,1.68),
  Systolic_BP=c(118,145,125,155,110),
  Diastolic_BP=c(78,95,82,98,75),
  Cholesterol=c(180,250,190,270,170)
)
print(patient)

patient$BMI<-patient$Weight/patient$Height^2
print(patient)
patient$Health_Status<-ifelse(
  patient$BMI>=18.5 &
    patient$BMI<=24.9 &
    patient$Systolic_BP<120 &
    patient$Diastolic_BP<80 &
    patient$Cholesterol<200,
  "Healthy",
  "Needs Medical Chcekup"
)
print(patient)
write.xlsx(patient,"C:/Users/keyur/Documents/big-data practicals/syallbus practicals/Patient_Health_Report.xlsx",rowNames=FALSE)
print("Excel File Ceated Successfully")