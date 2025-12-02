echo "First Come First Server"
read -p "Enter numbers of process: " n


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
# echo "init data"
# for((i=0;i<n;i++))
# do
#     echo "${p[$i]}     ${at[$i]}    ${bt[$i]}"
# done

for ((i=0;i<n;i++))
do
   for((j=0;j<n-i-1;j++))
   do
       if (( ${at[$j]} > ${at[$((j+1))]} )); then
          
           temp=${at[$j]}
           at[$j]=${at[$((j+1))]}
           at[$((j+1))]=$temp

          
           temp=${bt[$j]}
           bt[$j]=${bt[$((j+1))]}
           bt[$((j+1))]=$temp

          
           temp=${p[$j]}
           p[$j]=${p[$((j+1))]}
           p[$((j+1))]=$temp
       fi
   done
done
# echo "after short"
# for((i=0;i<n;i++))
# do
#     echo "${p[$i]}     ${at[$i]}    ${bt[$i]}"
# done
time=0
for((i=0;i<n;i++))
do
   if (( time < ${at[$i]} )); then
       time=${at[$i]}
   fi
   time=$((time + ${bt[$i]}))
   ct[$i]=$time
   tat[$i]=$((ct[$i] - at[$i]))
   wt[$i]=$((tat[$i] - bt[$i]))
done


for ((i=0;i<n;i++))
do
   for((j=0;j<n-i-1;j++))
   do
       if (( ${p[$j]} > ${p[$((j+1))]} )); then
          
           temp=${p[$j]}
           p[$j]=${p[$((j+1))]}
           p[$((j+1))]=$temp

           temp=${at[$j]}
           at[$j]=${at[$((j+1))]}
           at[$((j+1))]=$temp

          
           temp=${bt[$j]}
           bt[$j]=${bt[$((j+1))]}
           bt[$((j+1))]=$temp

          
           temp=${ct[$j]}
           ct[$j]=${ct[$((j+1))]}
           ct[$((j+1))]=$temp
          
           temp=${tat[$j]}
           tat[$j]=${tat[$((j+1))]}
           tat[$((j+1))]=$temp

           temp=${wt[$j]}
           wt[$j]=${wt[$((j+1))]}
           wt[$((j+1))]=$temp
       fi
   done
done

tatTotal=0
wtTotal=0
for((i=0;i<n;i++))
do
   tatTotal=$((tatTotal+tat[$i]))
   wtTotal=$((wtTotal+wt[$i]))
   echo "${p[$i]}     ${at[$i]}    ${bt[$i]}      ${ct[$i]}    ${tat[$i]}   ${wt[$i]}"
done
tatAvg=$(echo "scale=2; $tatTotal/$n" | bc)
wtAvg=$(echo "scale=2; $wtTotal/$n" | bc)
printf "Trun around avg= %.2f\n" "$tatAvg"
printf "Wating time avg= %.2f\n" "$wtAvg"

