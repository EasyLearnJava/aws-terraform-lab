# aws-terraform-lab

Deploys a static website to Amazon S3 using a local Terraform module.

## Layout

```
new-website/
  main.tf                 root module: provider, calls the s3_website module, prints outputs
  index.html              the page that gets uploaded
  .terraform.lock.hcl     pins the AWS provider version
  modules/
    s3_website/
      variables.tf        inputs: bucket_name, index_file
      main.tf             bucket, website hosting, public access block, public read policy, index.html upload
      outputs.tf          website_url, website_bucket_arn
```

## Changes already made

- `modules/s3_website/outputs.tf`: added `website_bucket_arn`, so the module returns the bucket ARN.
- `main.tf`: added `s3_bucket_arn`, so the root prints that ARN.
- `main.tf`: set `bucket_name` to `aws-terraform-lab-4431ap7o`. S3 bucket names are global, so change it if it is taken.

## Run

```
git clone https://github.com/EasyLearnJava/aws-terraform-lab.git
cd aws-terraform-lab/new-website
terraform init
terraform plan      # expect: 5 to add, outputs my_website_url and s3_bucket_arn
terraform apply     # type yes
```

Open the `my_website_url` value in a browser. It should show "Your First Terraform Website!".

## Clean up

```
terraform destroy   # type yes
```

## Notes

- The bucket is public on purpose. Do not put private files in it.
- If your AWS account blocks public access at the account level, the bucket policy step fails.
- The website endpoint is HTTP only.
