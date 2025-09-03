
---

## ⚙️ `setup.ps1` (Windows Setup Script)

```powershell
# setup.ps1 — Windows onboarding for dbt

Write-Host "🔧 Setting up dbt environment..."

# Create virtual environment
python -m venv .venv
.\.venv\Scripts\Activate.ps1

# Upgrade pip and install dependencies
pip install --upgrade pip
pip install -r requirements.txt

# Validate dbt installation
dbt --version

# Optional: Copy profiles template
$profilePath = "$env:USERPROFILE\.dbt\profiles.yml"
if (!(Test-Path $profilePath)) {
    Copy-Item ".\docs\profiles-template.yml" -Destination $profilePath
    Write-Host "✅ profiles.yml copied to $profilePath"
} else {
    Write-Host "⚠️ profiles.yml already exists. Skipping copy."
}

Write-Host "✅ Setup complete. Run 'dbt debug' to verify connection."
