#create data frame
players<-data.frame(
  Name=c("Shubman","Dhoni","Virat","Rohit","Hardik"),
  Team=c("GT","CSK","MI","MI","MI"),
  Matches_Played=c(250,280,270,150,130),
  Runs=c(5200,8500,7000,3200,500)
)
print(players)
#a.) store the details in the csv file
write.csv(players,
          "C:/Users/keyur/Documents/big-data practicals/syallbus practicals/players.csv",
          row.names = FALSE)

print("Data stored Successfully")
players<-read.csv("C:/Users/keyur/Documents/big-data practicals/syallbus practicals/players.csv")
print(players)
#b. display the details of a single player by entering the name
player_name<-readline("Enter Player Name:")
player_details<-subset(players,Name==player_name)
print(player_details)
#c. display the full details of a player who has secured maximum score
max_player<-players[which.max(players$Runs),]
print("Player with Maximum Runs")
print(max_player)
#d.display the average score of each team.
#syntax Aggregate(column ~ group,data = dataframe,function)
avg_team<-aggregate(Runs ~ Team,
                    data=players,
                    mean)
print("Average Runs Of Each Team")
print(avg_team)
#e.Update the score of a particular team and store the details in .csv through R
player_name <- readline("Enter player name to update: ")
new_score <- as.numeric(readline("enter new score: "))
if(player_name%in%players$Name)
{
  players$Runs[players$Name == player_name] <- new_score
  print("updated players details")
  print(players)
}