# Using build artefacts stored in S3

The `folder_path` input must be a folder on the machine running Terraform. S3 URIs, e.g. `s3://my-bucket/open-next.zip`, are not supported.

This is because the module reads the `.open-next` folder when planning to:

- determine which functions, origins and behaviours to create from `open-next.output.json` (open next v3)
- zip the function code
- list and hash the assets and cache files, which are uploaded to the website bucket when applying

If you build your application in a different pipeline or repository to your infrastructure, you can store the build in S3 and download it before running Terraform.

*NOTE:* The `function_code.s3` inputs only change where the code for an individual function is loaded from. The assets, cache and `open-next.output.json` still need to be available locally. See [using S3 for function code only](#using-s3-for-function-code-only) for more information.

## Upload the build

Run the following in your application pipeline after building the application with open next. Using a unique key for each build, e.g. the commit SHA, allows you to choose which build is deployed and to roll back to a previous build.

```sh
zip -r -y open-next.zip .open-next
aws s3 cp open-next.zip "s3://<<bucket name>>/<<build id>>/open-next.zip"
```

The `-y` flag keeps symbolic links as links, which some package managers, e.g. pnpm, rely on.

## Download the build and deploy

Run the following in your infrastructure pipeline, from the folder containing your Terraform configuration.

```sh
aws s3 cp "s3://<<bucket name>>/<<build id>>/open-next.zip" open-next.zip
rm -rf .open-next
unzip -q open-next.zip

terraform init
terraform apply
```

Removing the existing `.open-next` folder prevents files from a previous build from being deployed.

Then set `folder_path` to the extracted folder.

```tf
folder_path = "./.open-next"
```

For multi-zone deployments, repeat these steps for each zone, extracting each build to a separate folder, and set the `folder_path` of each zone.

*NOTE:* If you run `terraform plan` and `terraform apply` as separate pipeline jobs, the same build must be available at the same path in both jobs. The zip files the module creates when planning are also needed when applying, so pass the whole `.open-next` folder from the plan job to the apply job instead of downloading it again.

## Using S3 for function code only

If the code for a function is too large to be uploaded directly to Lambda, you can upload a zip of the function code to S3 and reference it. The bucket must be in the same region as the function.

```tf
server_function = {
  function_code = {
    s3 = {
      bucket         = "<<bucket name>>"
      key            = "<<path to the server function zip>>"
      object_version = "<<object version>>"
    }
  }
}
```

It is recommended to set `object_version`, or to use a unique key for each build, so Terraform can detect when the code has changed.

You still need to set `folder_path` to a local copy of the `.open-next` folder.
