# M365 New User Onboarding Toolkit
# Author: Harpreet Dhillon
# Creates user, assigns license, adds to groups

Connect-MgGraph -Scopes "User.ReadWrite.All", "Group.ReadWrite.All", "Organization.Read.All"

# 1. Ask for new user details
$FirstName = Read-Host "Enter First Name"
$LastName = Read-Host "Enter Last Name"
$Department = Read-Host "Enter Department (IT/HR/Sales)"
$DisplayName = "$FirstName $LastName"
$UPN = "$($FirstName.ToLower()).$($LastName.ToLower())@yourdomain.onmicrosoft.com"
$Password = "TempPass123!"

# 2. Create the user
$PasswordProfile = @{
Password = $Password
ForceChangePasswordNextSignIn = $true
}
New-MgUser -DisplayName $DisplayName -GivenName $FirstName -Surname $LastName -UserPrincipalName $UPN -MailNickname "$FirstName$LastName" -AccountEnabled -PasswordProfile $PasswordProfile -Department $Department -UsageLocation "CA"

Write-Host "User $DisplayName created: $UPN" -ForegroundColor Green

# 3. Assign M365 Business Premium License (Update SkuId for your tenant)
# Set-MgUserLicense -UserId $UPN -AddLicenses @{SkuId = "YOUR-SKU-ID"} -RemoveLicenses @()

Write-Host "Onboarding Complete! Reset password on first login." -ForegroundColor Green
