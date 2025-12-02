
## Instructions to setup the Terminology Server

```Bash

# Setup Docker and git

sudo apt update
sudo apt install -y git unzip openjdk-17-jre maven
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh ./get-docker.sh
sudo usermod -aG docker $USER
newgrp docker
mkdir hapi
cd hapi
wget https://github.com/hapifhir/hapi-fhir/releases/download/v7.4.5/hapi-fhir-7.4.5-cli.zip
unzip hapi-fhir-7.4.5-cli.zip
chmod +x hapi-fhir-cli
export PATH="/home/ubuntu/hapi:$PATH"
cd ..
mkdir jib
cd jib
wget https://github.com/GoogleContainerTools/jib/releases/download/v0.13.0-cli/jib-jre-0.13.0.zip
unzip jib-jre-0.13.0.zip 
export PATH="/home/ubuntu/jib/jib-0.13.0/bin:$PATH"
git clone https://github.com/IHTSDO/snowstorm.git
cd snowstorm
git checkout fhir-fixes
mvn compile jib:dockerBuild -P docker-arm64
docker compose up -d
cd ..
mkdir data
# Pull Data for Snowstorm
wget -O file_name 'S3 Presigned URL'

# Upload LOINC Data
hapi-fhir-cli upload-terminology -d Loinc_2.78.zip -v r4 -t http://localhost/fhir -u http://loinc.org -s 10GB
# UCUM Units
curl --form file=@io.kaicode-1.0.0.tar.gz --form resourceUrls='*' http://localhost/fhir-admin/load-package
# International Edition
curl -i -X 'POST' \
  'http://localhost/imports' \
  -H 'accept: */*' \
  -H 'Content-Type: application/json' \
  -d '{
  "type": "SNAPSHOT",
  "branchPath": "MAIN",
  "createCodeSystemVersion": true
}'
curl -X POST --header 'Content-Type: multipart/form-data' --header 'Accept: application/json' -F file=@SnomedCT_InternationalRF2_PRODUCTION_20241101T120000Z.zip 'http://localhost/imports/db8af937-9849-4837-9186-8edd5ae917e4/archive'

# Create Code System

curl -i -X 'POST' \
  'http://localhost/codesystems' \
  -H 'accept: */*' \
  -H 'Content-Type: application/json' \
  -d '{
  "name": "India Edition",
  "dependantVersionEffectiveTime": 20241101,
  "countryCode": "in",
  "shortName": "SNOMEDCT-IN",
  "branchPath": "MAIN/SNOMEDCT-IN"
}'

curl -i -X 'POST' \
  'http://localhost/imports' \
  -H 'accept: */*' \
  -H 'Content-Type: application/json' \
  -d '{
  "type": "SNAPSHOT",
  "branchPath": "MAIN/SNOMEDCT-IN",
  "createCodeSystemVersion": false
}'

# Cleaned up archive imported ( sid changed to id ) 

curl -X POST --header 'Content-Type: multipart/form-data' --header 'Accept: application/json' -F file=@india_ref_set.zip 'http://localhost/imports/93f30a22-801b-4bbc-b203-ecbc08a79b33/archive'

curl -i -X 'POST' \
  'http://localhost/imports' \
  -H 'accept: */*' \
  -H 'Content-Type: application/json' \
  -d '{
  "type": "SNAPSHOT",
  "branchPath": "MAIN/SNOMEDCT-IN",
  "createCodeSystemVersion": true
}'
curl -X POST --header 'Content-Type: multipart/form-data' --header 'Accept: application/json' -F file=@SnomedCT_IndiaDrugExtensionRF2_PRODUCTION_IN1000189_20241129T120000Z.zip 'http://localhost/imports/4ce6b819-eede-49fa-933f-d1c4f17512c4/archive'
```


# Instructions to load up FHIR HL7 Data

sudo apt-get install npm

