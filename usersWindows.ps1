function Prompt-Policy {
    param(
        $policyName
    )
    # Defining title and message
    $title = "[*] " + $policyName
    $message = "Would you like to check the policy '$policyName'?"

    # Defining options
    $yes = New-Object System.Management.Automation.Host.ChoiceDescription "&Yes", "Check ""$policyName"""
    $no = New-Object System.Management.Automation.Host.ChoiceDescription "&No", "Skip ""$policyName"""
    $options = [System.Management.Automation.Host.ChoiceDescription[]]($yes, $no)

    # Presenting the choice to the user, yes is default
    # Note to self: 0 means yes, 1 means no
    $result = $host.ui.PromptForChoice($title, $message, $options, 0)

    # Returning the result
    return $result
}

function Prompt-User {
    param(
        $userName,
        $action
    )
    # Defining title and message
    $title = "[*] " + $userName
    $message = $action

    # Defining options
    $yes = New-Object System.Management.Automation.Host.ChoiceDescription "&Yes", "Check ""$policyName"""
    $no = New-Object System.Management.Automation.Host.ChoiceDescription "&No", "Skip ""$policyName"""
    $options = [System.Management.Automation.Host.ChoiceDescription[]]($yes, $no)

    # Presenting the choice to the user, yes is default
    # Note to self: 0 means yes, 1 means no
    $result = $host.ui.PromptForChoice($title, $message, $options, 0)

    # Returning the result
    return $result
}

function Test-BlankPassword {
    param(
        $userName
    )
    # Load the Windows logon API once
    if (-not ("Win32.LogonApi" -as [type])) {
        Add-Type -Namespace Win32 -Name LogonApi -MemberDefinition @'
[DllImport("advapi32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
public static extern bool LogonUser(string lpszUsername, string lpszDomain, string lpszPassword, int dwLogonType, int dwLogonProvider, out IntPtr phToken);
[DllImport("kernel32.dll", SetLastError = true)]
public static extern bool CloseHandle(IntPtr hObject);
'@
    }

    # Try to log on with an empty password. Type 3 is network, type 2 is interactive.
    # Success means the password is blank. Error 1327 means the password is blank but blank passwords
    # are limited to the console. Error 1385 means that logon type is not allowed for the user, so try the next type.
    # Any other error means the user has a real password.
    foreach ($logonType in @(3, 2)) {
        $token = [IntPtr]::Zero
        $success = [Win32.LogonApi]::LogonUser($userName, ".", "", $logonType, 0, [ref]$token)
        $errorCode = [System.Runtime.InteropServices.Marshal]::GetLastWin32Error()

        if ($success) {
            [void][Win32.LogonApi]::CloseHandle($token)
            return $true
        }
        if ($errorCode -eq 1327) {
            return $true
        }
        if ($errorCode -ne 1385) {
            return $false
        }
    }
    return $false
}

#########################################################################################

$currentPolicy = "Remove unauthorized users"
$checkUnauthorizedUsers = Prompt-Policy -policyName $currentPolicy

if ($checkUnauthorizedUsers -eq 0) {
    # Get list of authorized users
    $prompt = @"

Enter the authorized users list. Separate with commas.
Example: alice,bob,charlie,jane
Users
"@

    $authorizedUsers = @((Read-Host $prompt) -split ",")

    # Get list of all users
    $currentUsers = @((Get-LocalUser).Name)

    # Default users
    $defaults = @("Administrator", "Guest", "DefaultAccount", "WDAGUtilityAccount")

    # Inform the user

    # Loop through each current user. If it isn't a default user, check if it's in authorized users. If it isn't, ask the user if it should be removed. If yes, remove it.
    foreach ($currentUser in $currentUsers) {
        if ($defaults -notcontains $currentUser) {
            if ($authorizedUsers -notcontains $currentUser) {
                $deleteUser = Prompt-User -userName $currentUser -action "User '$currentUser' is not in the provided list of authorized users. Would you like to delete them?"
                if ($deleteUser -eq 0) {
                    # Remove user
                    Remove-LocalUser -Name $currentUser

                    Write-Host "`n`t`t[!] Removed user '$currentUser'"
                } else {
                    Write-Host "`n`t`tIgnoring user '$currentUser'..."
                }
            }
        }
    }
} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}

#########################################################################################

$currentPolicy = "Add new users"
$doAddUsers = Prompt-Policy -policyName $currentPolicy

if ($doAddUsers -eq 0) {
    # Get list of users to add
    $prompt = @"

Enter the list of users to make accounts for. Separate with commas.
Example: carlisle,burma,emma
New users
"@
    $usersToAdd = @((Read-Host $prompt) -split ",")

    # Get the secure password
    $prompt = @"

Enter the secure password. If none is provided, the default 'CyberPatriot123!' will be used.
Password
"@
    $passwordText = Read-Host $prompt

    # If none is provided, set password to secure default
    if ($null -eq $passwordText -or $passwordText -eq "") {
        $passwordText = "CyberPatriot123!"
    }
    $password = ConvertTo-SecureString $passwordText -AsPlainText -Force

    # Make accounts with passwords
    foreach ($user in $usersToAdd) {
            # Create account
            New-LocalUser -Name $user -Password $password | Out-Null

            # Force password reset on next login
            net user $user /logonpasswordch:yes | Out-Null

            # Show as password protected
            net user $user /passwordreq:yes | Out-Null

            Write-Host "`n`t`t[!] Added user '$user'"
        }
} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}

#########################################################################################

$currentPolicy = "Remove any users that should not be administrators from administrators"
$checkAdmins = Prompt-Policy -policyName $currentPolicy

if ($checkAdmins -eq 0) {
    # Get admin list
    $prompt = @"
Enter the authorized administrators list. Separate with commas.
Example: ellise,jamielou,sydney,caitlin,rachel
Users
"@
    $adminNames = @((Read-Host $prompt) -split ",")

    $admins = @()
    foreach ($adminName in $adminNames) {
        $admins += "$env:COMPUTERNAME\$adminName"
    }
    
    # Get current admins
    $currentAdmins = @((Get-LocalGroupMember -Group "Administrators").Name)

    # Loop through current admins, see if it isn't Administrator, if it isn't in admins. If so, ask to remove.
    foreach ($currentAdmin in $currentAdmins) {
        if ($currentAdmin -ne "CP\Administrator" -and $admins -notcontains $currentAdmin) {
            $removeAdmin = Prompt-User -userName $currentAdmin -action "User '$currentAdmin' is not in the provided list of authorized admins. Would you like to remove them?"
                if ($removeAdmin -eq 0) {
                    Write-Host "`n`t`tRemoving admin '$currentAdmin'..."

                    # Remove user
                    Remove-LocalGroupMember -Group "Administrators" -Member $currentAdmin

                    Write-Host "`n`t`t[!] Removed admin '$currentAdmin'"
                } else {
                    Write-Host "`n`t`tIgnoring user '$currentAdmin'..."
                }
        }
    }
    Write-Host "`n`t`t[!] Removed all unauthorized admins"
} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}

#########################################################################################

$currentPolicy = "Add administrators"
$doAddAdmins = Prompt-Policy -policyName $currentPolicy
if ($doAddAdmins -eq 0) {
    # Get list of admins to add
    $prompt = @"

Enter the list of admins to make accounts for. Separate with commas.
Example: franki,bernadette
New admins
"@
    $adminsToAdd = @((Read-Host $prompt) -split ",")

    # Add admins
    Add-LocalGroupMember -Group "Administrators" -Member $adminsToAdd

    Write-Host "`n`t[!] Added new admins to Administrators"

} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}

#########################################################################################

# NOTE: THIS PART OF THE SCRIPT DOES NOT ACTUALLY CHECK IF PASSWORDS MEET COMPLEXITY REQUIREMENTS.
# IT IS THE USER'S RESPONSIBILITY TO SEE ALL GIVEN PASSWORDS AND CORRECT THE INSECURE ONES.
# ADMIN PASSWORDS ARE GIVEN SO THIS SHOULD NOT BE HARD

$currentPolicy = "Change insecure passwords"
$checkInsecurePW = Prompt-Policy -policyName $currentPolicy

if ($checkInsecurePW -eq 0) {
    # Get list of users to change
    $prompt = @"

Enter the list of users to change passwords for. Separate with commas.
Example: meta,delta
Users to change passwords for
"@
    $users = @((Read-Host $prompt) -split ",")

    # Get the secure password
    $prompt = @"

Enter the secure password. If none is provided, the default 'CyberPatriot123!' will be used.
Password
"@
    $passwordText = Read-Host $prompt

    # If none is provided, set password to secure default
    if ($null -eq $passwordText -or $passwordText -eq "") {
        $passwordText = "CyberPatriot123!"
    }
    $password = ConvertTo-SecureString $passwordText -AsPlainText -Force

    # Set password
    foreach ($user in $users) {
        Set-LocalUser -Name $user -Password $password
    }

    Write-Host "`n`t[!] Changed insecure password for all given users"

} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}

#########################################################################################

$currentPolicy = "Give any users without passwords a password"
$checkNoPasswordUsers = Prompt-Policy -policyName $currentPolicy

if ($checkNoPasswordUsers -eq 0) {
    Write-Host "`n`t[!] Checking '$currentPolicy'"

    # Get enabled users that are not "Password protected": a password is not required, one was never set, or the password is blank
    $noPasswordUsers = @(Get-LocalUser | Where-Object { $_.Enabled -and ((-not $_.PasswordRequired) -or ($null -eq $_.PasswordLastSet) -or (Test-BlankPassword -userName $_.Name)) })

    if ($noPasswordUsers.Count -eq 0) {
        Write-Host "`n`t`tAll enabled users have passwords."
    } else {
        # Get the secure password
        $prompt = @"

Enter the secure password. If none is provided, the default 'CyberPatriot123!' will be used.
Password
"@
        $passwordText = Read-Host $prompt

        # If none is provided, set password to secure default
        if ($null -eq $passwordText -or $passwordText -eq "") {
            $passwordText = "CyberPatriot123!"
        }
        $password = ConvertTo-SecureString $passwordText -AsPlainText -Force

        # Loop through each user without a password. Ask the user if they should be given one. If yes, give it.
        foreach ($noPasswordUser in $noPasswordUsers) {
            $userName = $noPasswordUser.Name
            $givePassword = Prompt-User -userName $userName -action "User '$userName' does not have a password. Would you like to give them one?"
            if ($givePassword -eq 0) {
                # Set password
                Set-LocalUser -Name $userName -Password $password

                # Force password reset on next login
                net user $userName /logonpasswordchg:yes | Out-Null

                # Show as password protected
                net user $userName /passwordreq:yes | Out-Null

                Write-Host "`n`t`t[!] Gave user '$userName' a password"
            } else {
                Write-Host "`n`t`tIgnoring user '$userName'..."
            }
        }
    }
} else {
    Write-Host "`n`t[!] Skipping '$currentPolicy'"
}
