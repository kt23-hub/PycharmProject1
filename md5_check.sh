#!/bin/bash
#
#
read -p "Enter path for control: " pathcheck

if [ ! -d "$pathcheck" ]
  then
      echo "Error Directory not found"
      exit 1
fi

read -p "Enter path for result file: " pathresult
mkdir -p $pathresult


name_file=$pathresult/$(basename $pathcheck)-"md5-sum.txt"

for dir in $pathcheck/*
  do
    if [ -f "$dir" ]
      then
        md5sum "$dir" >> $name_file
    fi
  done









  

