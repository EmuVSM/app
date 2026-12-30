# Sign one file with Azure Artifact Signing. cargo-packager runs this for the
# application, the uninstaller and the installer. The credentials are the Azure
# CLI session that azure/login opened through OIDC: no secret is stored.
param([Parameter(Mandatory = $true)][string]$Path)

$ErrorActionPreference = 'Stop'
foreach ($name in 'AZURE_SIGNING_ENDPOINT', 'AZURE_SIGNING_ACCOUNT', 'AZURE_CERTIFICATE_PROFILE') {
    if (-not [Environment]::GetEnvironmentVariable($name)) { throw "$name is not set" }
}

Invoke-ArtifactSigning `
    -Endpoint $env:AZURE_SIGNING_ENDPOINT `
    -CodeSigningAccountName $env:AZURE_SIGNING_ACCOUNT `
    -CertificateProfileName $env:AZURE_CERTIFICATE_PROFILE `
    -Files $Path `
    -FileDigest SHA256 `
    -TimestampRfc3161 'http://timestamp.acs.microsoft.com' `
    -TimestampDigest SHA256
