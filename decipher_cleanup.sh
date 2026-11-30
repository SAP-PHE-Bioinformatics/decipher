#!/bin/sh

# run this script to cleanup decipher temp files and slurm logs after sample QC has been confirmed
### the input file is the full path to the run's QC config file
### to run the script: /path/to/decipher/decipher_cleanup.sh /path/to/QC_checkpoint_config.yaml

input=${1?Error:no QC_checkpoint_config.yaml given}
dir=$( dirname $input )

cd $dir

echo "The following files and folders were cleaned up from this decipher folder on this date: `date "+%Y%m%d"`" >> decipher_cleanup.log

### remove temp files, and intermediate processing sh*ver read files
for i in `grep "-" QC_checkpoint_config.yaml | cut -f 2 -d " " | cut -f 2 -d "'"` ;
do 
echo now removing these temp files for sample ID: "$i" >> decipher_cleanup.log
echo "$i"/sh*ver/sh*ver_output/temp_* >> decipher_cleanup.log
rm "$i"/sh*ver/sh*ver_output/temp_* 
echo now removing these intermediate fastq files for sample ID: "$i" >> decipher_cleanup.log
echo "$i"/sh*ver/sh*ver_output/"$i"_convert_*.fastq >> decipher_cleanup.log
rm "$i"/sh*ver/sh*ver_output/"$i"_convert_*.fastq
echo now removing this input folder containing more intermediate fastq files for sample ID: "$i" >> decipher_cleanup.log
echo "$i"/sh*ver/sh*ver_input/ >> decipher_cleanup.log
rm -r "$i"/sh*ver/sh*ver_input/
done

### remove slurm files and intermediate processing trim read files (log files are maintained in .snakemake/log folder)
echo now removing intermediate trimmed fastq files for all samples >> decipher_cleanup.log
echo ./trim >> decipher_cleanup.log
rm -r ./trim
echo now removing these verbose log files >> decipher_cleanup.log
echo ./slurm* >> decipher_cleanup.log
rm ./slurm*
echo "To know how samples were processed, see the .snakemake/log/* files inside this run folder" >> decipher_cleanup.log
