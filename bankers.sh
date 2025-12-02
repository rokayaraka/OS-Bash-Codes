#!/bin/bash


echo "---- Banker's Algorithm (Shell Script) ----"


# Input number of processes and resources
read -p "Enter number of processes: " n
read -p "Enter number of resource types: " m


# Declare arrays
declare -A alloc max need
avail=()
finish=()
safeSeq=()


echo "Enter Allocation Matrix ($n x $m):"
for ((i=0; i<n; i++))
do
    for ((j=0; j<m; j++))
    do
        read alloc[$i,$j]
    done
done


echo "Enter Maximum Requirement Matrix ($n x $m):"
for ((i=0; i<n; i++))
do
    for ((j=0; j<m; j++))
    do
        read max[$i,$j]
    done
done


echo "Enter Available Resources (size $m):"
for ((i=0; i<m; i++))
do
    read avail[$i]
done


# Calculate need matrix
echo -e "\nNeed Matrix:"
for ((i=0; i<n; i++))
do
    for ((j=0; j<m; j++))
    do
        need[$i,$j]=$(( ${max[$i,$j]} - ${alloc[$i,$j]} ))
        echo -n "${need[$i,$j]} "
    done
    echo ""
done


# Initialize finish flags
for ((i=0; i<n; i++))
do
    finish[$i]=0
done


count=0


# Banker's Algorithm
while [ $count -lt $n ]
do
    found=0


    for ((i=0; i<n; i++))
    do
        if [ ${finish[$i]} -eq 0 ]
        then
            canAllocate=1


            for ((j=0; j<m; j++))
            do
                if [ ${need[$i,$j]} -gt ${avail[$j]} ]
                then
                    canAllocate=0
                    break
                fi
            done


            # If process can be safely allocated
            if [ $canAllocate -eq 1 ]
            then
                for ((k=0; k<m; k++))
                do
                    avail[$k]=$(( ${avail[$k]} + ${alloc[$i,$k]} ))
                done


                safeSeq[$count]=$i
                finish[$i]=1
                count=$((count+1))
                found=1
            fi
        fi
    done


    # If no process was allocated in this iteration → unsafe
    if [ $found -eq 0 ]
    then
        echo -e "\nThe system is NOT in a safe state."
        exit
    fi
done


# Print safe sequence
echo -e "\nThe system is in a SAFE state."
echo -n "Safe Sequence: "
for ((i=0; i<n; i++))
do
    echo -n "P${safeSeq[$i]} "
done
echo
