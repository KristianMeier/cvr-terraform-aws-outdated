import boto3

client = boto3.client("cloudfront")
response = client.list_distributions()

for distribution in response["DistributionList"]["Items"]:
    print(distribution["Id"], distribution["DomainName"])

# EJ3AUCZXBWKV0 dyctrfdknfcnc.cloudfront.net
