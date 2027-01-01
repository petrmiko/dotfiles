if (Get-Command zoxide -ErrorAction SilentlyContinue) {
    zoxide init powershell --cmd j | Out-String | Invoke-Expression
}

if (Get-Command eza.exe -ErrorAction SilentlyContinue) {
    function Invoke-Eza { eza.exe --group-directories-first --icons @args }
    function Invoke-EzaList { Invoke-Eza -l @args }

    Set-Alias ls Invoke-Eza -Option AllScope -Force
    Set-Alias ll Invoke-EzaList -Option AllScope -Force
    Set-Alias dir Invoke-Eza -Option AllScope -Force
}

if (Get-Command starship -ErrorAction SilentlyContinue) {
    starship init powershell | Out-String | Invoke-Expression
}

# mise wraps the existing prompt, so activate it after Starship.
if (Get-Command mise -ErrorAction SilentlyContinue) {
    mise activate pwsh | Out-String | Invoke-Expression
}

if (Get-Command atuin -ErrorAction SilentlyContinue) {
    atuin init powershell | Out-String | Invoke-Expression
}
