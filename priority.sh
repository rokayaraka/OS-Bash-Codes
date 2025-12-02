
read -p "Enter number of processes: " n

#arrays
p=()
at=()
bt=()
pt=()
ct=()
tat=()
wt=()

for((i=0;i<n;i++))
do 
   read -p "Arival time: " b
   read -p "Burst Time: " c
   read -p "Priority : " d
   p[$i]=$((i+1))
   at[$i]=$b
   bt[$i]=$c
   pt[$i]=$d
done

for ((i=0; i<n; i++)); do
   completed[$i]=0
done
time=0
count=0

while (( count < n ))
do
   smallest=-1
   # finding minimum pt
   for ((i=0; i<n; i++)); do
       if (( at[i] <= time && completed[i] == 0 )); then
           if (( smallest == -1 || pt[i] < pt[smallest] )); then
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


echo -e "\nProcess\tAT\tBT\tCT\tTAT\tWT"
for ((i=0; i<n; i++)); do
   echo -e "P${p[i]}\t${at[i]}\t${bt[i]}\t${pt[i]}\t${ct[i]}\t${tat[i]}\t${wt[i]}"
done
