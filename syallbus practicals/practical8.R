#create student data frame
students<- data.frame(
  rollno=c(1,2,3,4,5,6),
  name=c("vishwa","hetvi","himani","krishna","rudra","aashvi"),
  semester=c(7,7,7,7,7,7),
  BDA=c(100,100,100,100,100,49),
  Django=c(90,90,90,90,90,45),
  Agile=c(89,89,89,89,89,48),
  Angular=c(80,81,82,83,84,55),
  project=c(85,90,91,92,93,60)
)
print(students)

#calculate  total and percentage
students$Total <- students$BDA+
  students$Django+
  students$Agile+
  students$Angular+
  students$project

students$percentage <- students$Total/5
print(students)
View(students)
#a.displays the detailed mark sheet of particular student by passing the roll_no.
roll<-as.numeric(readline("Enter Roll Number"))
marksheet <-subset(students,rollno==roll)
print("Student Mark Sheet")
print(marksheet)  
View(marksheet)
#b.Display the list of students who has cleared in all subjects
pass_students<-subset(students,
                      BDA>=50 &
                      Django>=50 &
                      Agile>=50 &
                      Angular>=50 &
                      project>=50)
print("pass students")
print(pass_students)
View(pass_students)
#c.Calculate the total number of failed students
fail_students <- subset(students,
                        BDA < 50 |
                          Django < 50 |
                          Agile < 50 |
                          Angular < 50 |
                          project < 50)

print("Failed Students")
print(fail_students)
print("Total Failed Students")
print(nrow(fail_students))

View(fail_students)

#d.Display the total number of students who secured more than 60%
above60 <- subset(students, percentage > 60)

print("Students Secured More Than 60%")
print(above60)

print("Total Students Secured More Than 60%")
print(nrow(above60))

View(above60)
#e.Display the full details of the student who secured maximum marks
max_student <- students[which.max(students$Total), ]

print("Student with Maximum Marks")
print(max_student)

View(max_student)