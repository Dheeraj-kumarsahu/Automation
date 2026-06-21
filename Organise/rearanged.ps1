# Define the path to your Downloads folder (defaults to the folder where the script runs)
$DownloadsPath = Get-Location

# Define your extension-to-folder mapping using a hash table
$FolderMapping = @{
    "Images"    = @(".jpeg", ".jpg", ".png", ".gif", ".bmp", ".tiff",".heic")
    "Videos"    = @(".mp4", ".mkv", ".avi", ".mov", ".flv", ".wmv")
    "Audios"    = @(".mp3",".m4a",".wav")
    "Documents" = @(".pdf", ".docx", ".doc", ".xlsx", ".xls", ".pptx", ".txt",".csv")
    "Archives"  = @(".zip", ".rar", ".7z", ".tar", ".gz")
    "Programs"  = @(".exe", ".msi",".py",".bat",".app",".dmg",".pkg",".sh")
}

# Loop through each folder category and its associated extensions
foreach ($TargetFolder in $FolderMapping.Keys) {
    $Extensions = $FolderMapping[$TargetFolder]
    
    # Find all files in the current folder that match these extensions (excluding directories)
    $FilesToMove = Get-ChildItem -Path $DownloadsPath -File | Where-Object { $Extensions -contains $_.Extension.ToLower() }
    
    # If matching files exist, ensure the destination folder is created and move the files
    if ($FilesToMove) {
        $DestinationDirectory = Join-Path -Path $DownloadsPath -ChildPath $TargetFolder
        if (-not (Test-Path -Path $DestinationDirectory)) {
            New-Item -Path $DestinationDirectory -ItemType Directory | Out-Null
            Write-Host "Created folder: $TargetFolder" -ForegroundColor Cyan
        }
        
        foreach ($File in $FilesToMove) {
            # Skip the script itself if it happens to match an extension pattern
            if ($File.Name -eq $MyInvocation.MyCommand.Name) { continue }
            
            Move-Item -Path $File.FullName -Destination $DestinationDirectory -Force
            Write-Host "Moved: $($File.Name) -> $TargetFolder" -ForegroundColor Green
        }
    }
}

Write-Host "Downloads folder cleanup complete!" -ForegroundColor Yellow
