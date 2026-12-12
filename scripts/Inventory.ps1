# Read-only inventory and comparison. Send the first result to Export-Csv.
[CmdletBinding(DefaultParameterSetName='Scan')]
param(
    [Parameter(Mandatory,ParameterSetName='Scan',ValueFromPipelineByPropertyName)]
    [Alias('FullName')][string]$LiteralPath,
    [Parameter(Mandatory,ParameterSetName='Scan')]
    [ValidateSet('now','closed','backup','keep')][string]$Category,
    [Parameter(Mandatory,ParameterSetName='Check')][string]$Manifest
)
begin {
    $ErrorActionPreference = 'Stop'
    $seen = @{}
    function Read-CleanupEntry([string]$FilePath, [string]$Group, $Previous) {
        if ($FilePath -notmatch '^[A-Za-z]:\\' -or $FilePath.Substring(2).Contains(':') -or
            [IO.Path]::GetFullPath($FilePath) -cne $FilePath) { throw "Expected absolute local path: $FilePath" }
        if ($seen.ContainsKey($FilePath)) { return }
        $seen[$FilePath] = $true
        $status = 'Recorded'
        $detail = ''
        $item = $null
        try {
            $part = $FilePath.Substring(0,3)
            foreach ($name in $FilePath.Substring(3).Split('\')) {
                $part = [IO.Path]::Combine($part,$name)
                $node = Get-Item -Force -LiteralPath $part -ErrorAction Stop
                if ($node.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                    throw "Reparse point: $part"
                }
            }
            if ($node.PSIsContainer) { throw "Directory: $part" }
            $item = $node
            if ($null -ne $Previous) {
                $status = 'Unchanged'
                if ($Previous.Status -ne 'Recorded' -or $Group -notin 'now','closed','backup','keep') {
                    $status = 'Skipped'
                } elseif ([string]$item.Length -ne $Previous.Bytes -or
                          $item.CreationTimeUtc.ToString('o') -ne $Previous.CreatedUtc -or
                          $item.LastWriteTimeUtc.ToString('o') -ne $Previous.ModifiedUtc) {
                    $status = 'Changed'
                }
            }
        } catch [System.Management.Automation.ItemNotFoundException] {
            $status = 'Missing'
            $detail = $part
        } catch {
            $status = 'Skipped'
            $detail = $_.Exception.Message
        }
        [pscustomobject]@{
            Path = $FilePath
            Category = $Group
            Bytes = if ($item) { $item.Length }
            CreatedUtc = if ($item) { $item.CreationTimeUtc.ToString('o') }
            ModifiedUtc = if ($item) { $item.LastWriteTimeUtc.ToString('o') }
            Status = $status
            Detail = $detail
        }
    }
}
process {
    if ($PSCmdlet.ParameterSetName -eq 'Check') {
        Import-Csv -LiteralPath $Manifest -Encoding UTF8 | ForEach-Object {
            Read-CleanupEntry $_.Path $_.Category $_
        }
    } else {
        Read-CleanupEntry $LiteralPath $Category $null
    }
}
