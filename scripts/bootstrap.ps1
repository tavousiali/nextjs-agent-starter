
$ErrorActionPreference = "Stop"

function Write-Step {
    param([string]$Message)
    Write-Host "`n==> $Message" -ForegroundColor Cyan
}

function Invoke-NpmInstall {
    Push-Location $ProjectRoot
    try {
        npm install
        if ($LASTEXITCODE -ne 0) {
            throw "npm install failed."
        }
    }
    finally {
        Pop-Location
    }
}

function Invoke-Npx {
    param([string[]]$Arguments)

    & npx @Arguments

    if ($LASTEXITCODE -ne 0) {
        throw "Command failed: npx $($Arguments -join ' ')"
    }
}

$ProjectRoot = (Get-Location).Path

Write-Step "Checking project requirements"

if (-not (Test-Path (Join-Path $ProjectRoot "AGENTS.md"))) {
    throw "AGENTS.md was not found. Run this script from the repository root."
}

$RequiredFiles = @(
    "README.md",
    "README.template.md",
    "skills-manifest.json",
    ".agents/skills/zustand-patterns/SKILL.md",
    ".agents/skills/project-architecture/SKILL.md"
)

foreach ($File in $RequiredFiles) {
    if (-not (Test-Path (Join-Path $ProjectRoot $File))) {
        throw "Required file not found: $File"
    }
}

if (Test-Path (Join-Path $ProjectRoot "package.json")) {
    throw "A package.json already exists. This project may already be initialized."
}

$NodeVersion = (node -p "process.versions.node").Trim()
$NodeMajor = [int]($NodeVersion.Split(".")[0])
$NodeMinor = [int]($NodeVersion.Split(".")[1])

if (($NodeMajor -lt 22) -or (($NodeMajor -eq 22) -and ($NodeMinor -lt 20))) {
    throw "Node.js 22.20.0 or newer is required. Current version: $NodeVersion"
}

Write-Step "Reading skills manifest"

$ManifestPath = Join-Path $ProjectRoot "skills-manifest.json"
$Manifest = Get-Content $ManifestPath -Raw | ConvertFrom-Json

if (-not $Manifest.agents -or -not $Manifest.skillGroups) {
    throw "Invalid skills-manifest.json"
}

$TempAppPath = Join-Path ([System.IO.Path]::GetTempPath()) (
    "nextjs-bootstrap-" + [guid]::NewGuid().ToString("N")
)

try {
    Write-Step "Creating temporary Next.js application"

    New-Item -ItemType Directory -Path $TempAppPath -Force | Out-Null

    Invoke-Npx -Arguments @(
        "--yes",
        "create-next-app@latest",
        $TempAppPath,
        "--typescript",
        "--tailwind",
        "--eslint",
        "--app",
        "--src-dir",
        "--import-alias",
        "@/*",
        "--use-npm",
        "--yes",
        "--disable-git",
        "--no-agents-md",
        "--no-agent-feedback"
    )

    Write-Step "Copying Next.js application to repository root"

    $GeneratedItems = Get-ChildItem -LiteralPath $TempAppPath -Force |
        Where-Object {
            $_.Name -ne "README.md" -and
            $_.Name -ne "node_modules"
        }

    foreach ($Item in $GeneratedItems) {
        $Destination = Join-Path $ProjectRoot $Item.Name

        if (Test-Path $Destination) {
            throw "Destination already exists: $Destination"
        }

        Copy-Item -LiteralPath $Item.FullName -Destination $Destination -Recurse -Force
    }

    Write-Step "Installing project dependencies"

    Invoke-NpmInstall

    Write-Step "Installing configured Agent Skills"

    foreach ($Group in $Manifest.skillGroups) {
        Write-Host "`nInstalling skill group: $($Group.name)" -ForegroundColor Yellow

        $SkillArguments = @(
            "--yes",
            "skills",
            "add",
            $Group.source,
            "--skill"
        ) + @($Group.skills) + @(
            "--agent"
        ) + @($Manifest.agents) + @(
            "--copy",
            "--yes"
        )

        Invoke-Npx -Arguments $SkillArguments
    }

    Write-Step "Bootstrap completed successfully"

    Write-Host "`nNext steps:" -ForegroundColor Green
    Write-Host "1. Review the generated Next.js project."
    Write-Host "2. Configure your environment variables."
    Write-Host "3. Initialize Prisma 8 when you are ready."
}
finally {
    if (Test-Path $TempAppPath) {
        Remove-Item -LiteralPath $TempAppPath -Recurse -Force
    }
}
