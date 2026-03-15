function Get-MssageInfo {
    param (
        
    )
    begin {
        # Install-Module -Name TMOutput
    
        if ($IsWindows) {
            Import-Module $PSScriptRoot\functions\Get-WindowsInfo.psm1 -Force
            Import-Module $PSScriptRoot\logos\Get-WindowsLogo.psm1 -Force
            Get-WindowsLogo
        }

        if ($IsLinux) {
            Import-Module $PSScriptRoot\functions\Get-LinuxFamily.psm1 -Force
            Import-Module $PSScriptRoot\functions\Get-LinuxInfo.psm1 -Force
            $OSFamily = Get-LinuxFamily
            switch ($OSFamily) {
                "ubuntu" {
                    Import-Module  $PSScriptRoot\logos\Get-UbuntuLogo.psm1 -Force
                    Get-UbuntuLogo 
                }
                "debian" {
                    Import-Module  $PSScriptRoot\logos\Get-DebianLogo.psm1 -Force
                    Get-DebianLogo 
                }
                "rocky" {
                    Import-Module  $PSScriptRoot\logos\Get-RockyLogo.psm1 -Force
                    Get-RockyLogo 
                }
                default {
                    Import-Module  $PSScriptRoot\logos\Get-LinuxLogo.psm1 -Force
                    Get-LinuxLogo 
                }
            }
            
            
        
        }
  
    
        
    }
    process {
        if ($IsWindows) {
            Get-WindowsInfo
        }
        if ($IsLinux) {
            Get-LinuxInfo
        }
      



       
    }
    end {

    }
}
Get-MssageInfo