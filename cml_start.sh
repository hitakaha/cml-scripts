#!/bin/bash
# Simple script to start CML

### Global variables ###
# "CML_LAB" is the last string of the CML URL.
#
# Sample:
#   https://198.18.1.42/lab/1bd54715-ea2a-4bcb-bce8-eda5d9489d9c
# In the URL above, "1bd54715-ea2a-4bcb-bce8-eda5d9489d9c" is 
# the value of CML_Lab

CML_IP="198.168.1.1"
CML_USERNAME="admin"
CML_PASSWORD="myCmlPass"
CML_LAB="1bd54715-ea2a-4bcb-bce8-eda5d9489d9c"


### main ###
# Obtain CML Token
echo "### Obtain CML Token ###"
CML_TOKEN=$(curl -k -X "POST" \
  "https://${CML_IP}/api/v0/authenticate" \
  -H "accept: application/json" \
  -H "Content-Type: application/json" \
  -H "X-CML-CLIENT: SwaggerUI" \
  -d "{
  \"username\": \"${CML_USERNAME}\",
  \"password\": \"${CML_PASSWORD}\"
}")

if [[ -z $CML_TOKEN ]] ; then
    echo "!!! ERROR: Failed to obtain CML Token !!! "
    exit 1
fi

# Start CML
echo "### Starting CML... ###"

RET=$(curl -k -X "PUT" \
  "https://${CML_IP}/api/v0/labs/${CML_LAB}/start" \
  -H "accept: application/json" \
  -H "Authorization: Bearer ${CML_TOKEN//\"/}"\
  -H "X-CML-CLIENT: SwaggerUI")

if [[ -n ${RET} ]] ; then
    echo "!!! ERROR: Failed to start CML !!!"
    exit 1
fi

echo "### Successfully started CML ###"


