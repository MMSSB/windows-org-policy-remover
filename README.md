Windows & Browser Organization Policy Remover

A lightweight Windows Batch (.bat) utility designed to scan for connected work/school organization accounts (Microsoft Entra ID / MDM) and clear leftover Group Policy restrictions from Microsoft Edge, Google Chrome, and Windows.

Disclaimer: This tool is intended strictly for personal devices where a work or school account (e.g., Microsoft 365, Teams, Outlook) was previously signed in and left behind unwanted browser or system restrictions ("Managed by your organization"). Do not run this script on a company-owned or school-issued computer.

Features

Organization Status Scan: Checks Windows Entra ID / Domain join status (dsregcmd) and scans for active MDM enrollment UPNs.

Policy Detection: Scans the Windows Registry for leftover policy keys affecting Microsoft Edge, Google Chrome, and Windows system settings.

Safe Confirmation Prompt: Displays all detected accounts and policies first, asking for explicit confirmation (Y/N) before making any changes.

One-Click Policy Cleanup:

Closes active msedge.exe and chrome.exe processes to unlock policy caches.

Removes HKLM and HKCU policy keys for Microsoft Edge and Google Chrome.

Clears common Windows policy locks (Telemetry/DataCollection, Windows Update, Personalization, Notifications).

Forces an immediate Group Policy refresh (gpupdate /force).

Prerequisites

OS: Windows 10 or Windows 11

Privileges: Local Administrator access is required to read and modify HKEY_LOCAL_MACHINE registry keys.

Backup: Ensure you have a local Windows administrator account or personal Microsoft Account ready before disconnecting any organization accounts.

Usage

Download the Script:
Download Remove_Org_Policies.bat from this repository (or clone the repo):

git clone https://github.com/yourusername/your-repo-name.git


Run as Administrator:
Right-click Remove_Org_Policies.bat and select Run as administrator.

Review the Scan Output:

Step 1 displays any connected Entra ID tenants or MDM enrollments.

Step 2 lists any leftover registry policy folders found on your system.

Confirm Cleanup:
Type Y and press Enter when prompted to remove the detected policy restrictions.

Restart Your PC:
Reboot your computer to ensure all Windows settings and browser policies are completely cleared.

Important Limitations

Active Account Connections: Windows protects active Work or School account links at the system level. If Step 1 of the script displays a TenantName or UPN, you must also manually disconnect the account so Windows does not re-download the policies:

Open Settings (Win + I) > Accounts > Access work or school.

Select the work/school account and click Disconnect.

Windows Autopilot: If your device's hardware ID is registered to an organization via Windows Autopilot, local policy removal will not unenroll the hardware; only the organization's IT administrator can release the device from Microsoft Intune.

Verification

After running the script and restarting your PC, you can verify that browser restrictions are gone by navigating to:

Microsoft Edge: edge://policy

Google Chrome: chrome://policy

Both pages should show No policies set.

License

This project is open-source and available under the MIT License.
