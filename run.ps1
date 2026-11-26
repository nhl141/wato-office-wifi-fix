Get-NetAdapterAdvancedProperty -Name "Wi-Fi" | Format-Table DisplayName, DisplayValue

# Save the allowed values instead of just printing them
$values = (Get-NetAdapterAdvancedProperty -Name "Wi-Fi" -DisplayName "Preferred Band").ValidDisplayValues
$values   # still prints them so you can see the list

# Pick the one that mentions both "Prefer" and "5GHz"
$displayValue = $values | Where-Object { $_ -match 'Prefer' -and $_ -match '5\s?GHz' } | Select-Object -First 1

if ($displayValue) {
    Write-Host "Setting Preferred Band to: $displayValue"
    Set-NetAdapterAdvancedProperty -Name "Wi-Fi" -DisplayName "Preferred Band" -DisplayValue $displayValue
} else {
    Write-Host "No 'Prefer 5GHz' option found in the list above. Nothing changed."
}
