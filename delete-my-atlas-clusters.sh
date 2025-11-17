#!/bin/bash

### Variables ###
ATLAS_SERVICE_ACCOUNT_CLIENT_ID=<your_service_account_client_id>
ATLAS_SERVICE_ACCOUNT_CLIENT_SECRET=<your_service_account_client_secret>

ATLAS_API_VERSION=application/vnd.atlas.2025-03-12+json

# Step 1 - Using the API to get a Service Key token
ATLAS_OAUTH2_TOKEN=`echo -n "$ATLAS_SERVICE_ACCOUNT_CLIENT_ID:$ATLAS_SERVICE_ACCOUNT_CLIENT_SECRET" | base64 -w 0`
ATLAS_ACCESS_TOKEN=`curl -s --request POST --url https://cloud.mongodb.com/api/oauth/token --header 'accept: application/json' --header 'cache-control: no-cache' --header "authorization: Basic $ATLAS_OAUTH2_TOKEN" --header 'content-type: application/x-www-form-urlencoded' --data 'grant_type=client_credentials' | jq -r .access_token`

# Step 2 - Get projects
ATLAS_PROJECT_ID=`curl -s --request GET --url https://cloud.mongodb.com/api/atlas/v2/groups --header "Authorization: Bearer $ATLAS_ACCESS_TOKEN" --header "Accept: $ATLAS_API_VERSION" --header 'Content-Type: application/json' | jq -r .results[0].id`
echo "Atlas Project is: $ATLAS_PROJECT_ID"

# Step 3 - get clusters and name of them
ATLAS_CLUSTER_NAME=`curl -s --header "Authorization: Bearer $ATLAS_ACCESS_TOKEN" --header "Accept: $ATLAS_API_VERSION" -X GET "https://cloud.mongodb.com/api/atlas/v2/groups/$ATLAS_PROJECT_ID/clusters?pretty=true" | jq -r .results[0].name` 
echo "1st Cluster in project is: $ATLAS_CLUSTER_NAME"

# step 4 - remove 1st cluster
echo 'Please enter your choice: '
options=("Delete" "Quit")
select opt in "${options[@]}"
do
    case $opt in
        "Delete")
            echo "Deleting Atlas cluster $ATLAS_CLUSTER_NAME"
	    curl -s --header "Authorization: Bearer $ATLAS_ACCESS_TOKEN" --header "Accept: application/vnd.atlas.2025-03-12+json" -X DELETE "https://cloud.mongodb.com/api/atlas/v2/groups/$ATLAS_PROJECT_ID/clusters/$ATLAS_CLUSTER_NAME"
            echo
            break
            ;;
        "Quit")
            echo
            break
            ;;
        *) echo "invalid option $REPLY";;
    esac
done
