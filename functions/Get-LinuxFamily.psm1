function Get-LinuxFamily {
    begin {
        $os = Get-Content /etc/os-release | ConvertFrom-StringData
    }
    
    process {
        $OSFamily = $os.ID
    }
    
    end {
        return $OSFamily
    }
}