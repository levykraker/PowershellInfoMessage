function Get-LinuxInfo {
    [CmdletBinding()]
    param (
        
    )
    
    begin {
        # Get hostname
        $Hostname = Get-Content /etc/hostname
        # Get RamMemory
        $TotalRAMKB = (Get-Content /proc/meminfo | Select-String MemTotal).ToString().Split()[7]
        $TotalRAMGB = [math]::Round($TotalRAMKB / 1MB, 2)
        $AvailableRAM = (Get-Content /proc/meminfo | Select-String MemAvailable).ToString().Split()[3]
        $Used = $TotalRAMKB - $AvailableRAM
        $UsedRAM = [math]::Round($Used / 1MB, 2)


        #Get OS
        $os = Get-Content /etc/os-release | ConvertFrom-StringData
    }
    
    process {
        
        # Show Hostname 
        Write-host -NoNewline "Hostname: " -ForegroundColor DarkGreen
        Write-host  $Hostname -ForegroundColor DarkBlue
        Write-host ""

        # Show RAM
        Write-host  -NoNewline "RAM usage: " -ForegroundColor DarkGreen
        Write-host -NoNewline  $UsedRAM " GB "  -ForegroundColor DarkBlue
        Write-host -NoNewline "from " -ForegroundColor DarkGreen
        Write-host   $TotalRAMGB " GB "  -ForegroundColor DarkBlue
        Write-host ""

        # Show OS
        Write-host -NoNewline  "OS Name:"  -ForegroundColor DarkGreen
        Write-host -NoNewline $os.PRETTY_NAME -ForegroundColor DarkBlue
        Write-host ""

        # Show NIC
        [System.Net.NetworkInformation.NetworkInterface]::GetAllNetworkInterfaces() |
        ForEach-Object {
            $iface = $_
            $iface.GetIPProperties().UnicastAddresses |
            ForEach-Object {
                [PSCustomObject]@{
                    Interface = $iface.Name
                    IP        = $_.Address.IPAddressToString
                }
            }
        }


        #Show DISK 

        [System.IO.DriveInfo]::GetDrives() |
        Select-Object Name,
        DriveType,
        @{Name = "SizeGB"; Expression = { [math]::Round($_.TotalSize / 1GB, 2) } },
        @{Name = "FreeGB"; Expression = { [math]::Round($_.AvailableFreeSpace / 1GB, 2) } }
    }
    
    end {
        
    }
}