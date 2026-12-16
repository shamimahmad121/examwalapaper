# Usage: .\deploy.ps1 -DistributionId E1234ABCDEF
param(
  [string]$Bucket = "examwalapaper.in",
  [Parameter(Mandatory = $true)][string]$DistributionId
)
$ErrorActionPreference = "Stop"

ng build
if ($LASTEXITCODE -ne 0) { throw "Build failed" }

aws s3 sync dist/examwalapaper/browser "s3://$Bucket" --delete
if ($LASTEXITCODE -ne 0) { throw "S3 sync failed" }

aws cloudfront create-invalidation --distribution-id $DistributionId --paths "/*"
