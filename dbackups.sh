#!/bin/bash

:<<info 
this is script for daily backups of  
the files from folder scripts 

eg. ./dbackups dest.zip src

info

src=$1
dest=$2


timestamp=$(date '+%Y-%m-%d-%M-%S')

zip -r "$dest/backups-$timestamp.zip" "$src" 

aws s3 sync "$dest" s3://backups-bucket-d


echo "backup completed"

echo "new changes are there"
