param(
    [Parameter(Mandatory = $true)]
    [string]$DockerHubUsername,

    [string]$ImageName = "iris-app",

    [string]$Tag = "latest",

    [string]$DockerHubPassword = $env:DOCKERHUB_PASSWORD
)

$ErrorActionPreference = "Stop"

if (-not $DockerHubPassword) {
    throw "Docker Hub password is missing. Pass -DockerHubPassword or set the DOCKERHUB_PASSWORD environment variable."
}

$repo = "$DockerHubUsername/$ImageName"

Write-Host "Logging in to Docker Hub..."
docker login -u $DockerHubUsername -p $DockerHubPassword

Write-Host "Building image: $repo:$Tag"
docker build -t "$repo:$Tag" -t "$repo:latest" .

Write-Host "Pushing image: $repo:$Tag"
docker push "$repo:$Tag"

if ($Tag -ne "latest") {
    Write-Host "Pushing image: $repo:latest"
    docker push "$repo:latest"
}

Write-Host "Docker image pushed successfully: $repo:$Tag"
