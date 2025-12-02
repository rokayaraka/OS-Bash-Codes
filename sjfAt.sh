
read -p "Enter number of processes: " n

#arrays
p=()
at=()
bt=()
ct=()
tat=()
wt=()

for((i=0;i<n;i++))
do 
   read -p "Arival time: " b
   read -p "Burst Time: " c
   p[$i]=$((i+1))
   at[$i]=$b
   bt[$i]=$c
done

for ((i=0; i<n; i++)); do
   completed[$i]=0
done
time=0
count=0

while (( count < n ))
do
   smallest=-1
   # finding minimum bt
   for ((i=0; i<n; i++)); do
       if (( at[i] <= time && completed[i] == 0 )); then
           if (( smallest == -1 || bt[i] < bt[smallest] )); then
               smallest=$i
           fi
       fi
   done

   if (( smallest == -1 )); then
       ((time++))
       continue
   fi

   time=$(( time + bt[smallest] ))
   ct[$smallest]=$time
   tat[$smallest]=$(( ct[$smallest] - at[$smallest] ))
   wt[$smallest]=$(( tat[$smallest] - bt[$smallest] ))
   completed[$smallest]=1
   ((count++))
done


echo -e "\nProcess\tAT\tBT\tCT\tWT\tTAT"
for ((i=0; i<n; i++)); do
   echo -e "P${p[i]}\t${at[i]}\t${bt[i]}\t${ct[i]}\t${wt[i]}\t${tat[i]}"
done
