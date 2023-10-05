# First run aws autoscaling describe-auto-scaling-groups --query "AutoScalingGroups[*].AutoScalingGroupName" --output table
# Then you get something like: terraform-20231003062354097600000003
# Run python3 asg-public-ips.py

import boto3

# Define the name of your ASG here. Replace with your actual ASG name.
ASG_NAME = "terraform-20231003062354097600000003"

# Create a boto3 client for autoscaling and EC2
asg_client = boto3.client("autoscaling")
ec2_client = boto3.client("ec2")

# Fetch details of the specified ASG
response = asg_client.describe_auto_scaling_groups(AutoScalingGroupNames=[ASG_NAME])

# Extract instance IDs from the ASG details
instance_ids = [
    instance["InstanceId"] for instance in response["AutoScalingGroups"][0]["Instances"]
]

# Fetch details of instances
instances = ec2_client.describe_instances(InstanceIds=instance_ids)

# Extract and print the public IPs of the instances
for reservation in instances["Reservations"]:
    for instance in reservation["Instances"]:
        print(instance["PublicIpAddress"])
