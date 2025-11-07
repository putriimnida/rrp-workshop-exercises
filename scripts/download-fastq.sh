#!/bin/bash

# set error handling for the script
set -euo pipefail 

# set the working directory to this file's directory
cd "$(dirname "${BASH_SOURCE[0]}")" 

# "Constant" variables
study_id="SRP255885"
fastq_url="ftp://ftp.sra.ebi.ac.uk/vol1/fastq/SRR115/089/SRR11518889"

# define files and directories
fastq_r1="SRR11518889_1.fastq.gz"
fastq_r2="SRR11518889_2.fastq.gz"
fastq_dir="../data/raw/fastq/$study_id"

# create fastq directory
mkdir -p $fastq_dir


### obtain and "process" the R1 fastq file ###
echo "Obtaining ${fastq_r1}" # this is going to print 

# download the R1 fastq file
# the -O flag saves the file with its original (internet) name
curl -O $fastq_url/${fastq_r1} 

# explore the file: how many lines?
echo "The number of lines in $fastq_r1 is:"
gunzip -c $fastq_r1 | wc -l

# move the fastq file to its home
mv $fastq_r1 $fastq_dir


### obtain and "process" the R2 fastq file 
echo "Obtaining ${fastq_r2}" # this is going to print 

# download the R2 fastq file
# the -O flag saves the file with its original (internet) name
curl -O $fastq_url/${fastq_r2} 

# explore the file: how many lines?
echo "The number of lines in $fastq_r2 is:"
gunzip -c $fastq_r2 | wc -l

# move the fastq file to its home
mv $fastq_r2 $fastq_dir



# trim the files with fastp
fastp \
    -in1 $fastq_dir/$fastq_r1 \
    -in2 $fastq_dir/$fastq_r2 \
    -o $fastq_dir/SRR11518889_1.trimmed.fastq.gz \
    -O $fastq_dir/SRR11518889_2.trimmed.fastq.gz \
    --detect_adapter_for_pe \
    --thread 4 \
    --report_title "Fastp report for $study_id" \
    --html $fastq_dir/fastp_report_${study_id}.html \
    --json $fastq_dir/fastp_report_${study_id}.json


