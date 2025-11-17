# Delete my clusters

1. On Atlas create a service account for the project you want to clean up
2. Make sure the IP you will run the script from has access
3. Open `delete-my-atlas-clusters.sh` and fill in the details of your service account in the Variables section at the top
4. Run the script `bash delete-my-atlas-clusters.sh`
5. If you have more than one cluster, then run it again it will do one cluster per run

## Example output

```bash
user@workstation:~$ bash delete-my-atlas-clusters.sh 
Atlas Project is: 6800fe2b6fb11c306e3de1dd
1st Cluster in project is: delete-me
Please enter your choice: 
1) Delete
2) Quit
#? 1
Deleting Atlas cluster delete-me
{}
```
