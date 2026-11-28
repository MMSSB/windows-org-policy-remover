<div align="center">

  <img src="images/logo.png" alt="Project Logo" width="200">
  <h1>🛡️ Windows Org Policy Remover</h1>

**Scan and wipe leftover *"Managed by your organization"* restrictions from Windows, Microsoft Edge, and Google Chrome.**

[![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D6?style=for-the-badge&logo=windows&logoColor=white)](https://github.com/MMSSB/windows-org-policy-remover)
[![Language](https://img.shields.io/badge/Script-Batch%20(.bat)-4EAA25?style=for-the-badge&logo=windows-terminal&logoColor=white)](https://github.com/MMSSB/windows-org-policy-remover)
[![Docs](https://img.shields.io/badge/Docs-Live%20Website-10B981?style=for-the-badge&logo=readthedocs&logoColor=white)](https://mmssb.github.io/windows-org-policy-remover/)
[![Release](https://img.shields.io/github/v/release/MMSSB/windows-org-policy-remover?style=for-the-badge&color=blueviolet)](https://github.com/MMSSB/windows-org-policy-remover/releases/latest)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)](LICENSE)

<br />

[![🌐 Open Documentation Site](https://img.shields.io/badge/🌐_Open_Documentation_Site-10B981?style=for-the-badge)](https://mmssb.github.io/windows-org-policy-remover/) &nbsp; [![⬇️ Download Latest Release](https://img.shields.io/badge/⬇️_Download_Remove__Org__Policies.bat-2563EB?style=for-the-badge)](https://github.com/MMSSB/windows-org-policy-remover/releases/latest/download/Remove_Org_Policies.bat)

<br />

[Live Docs](https://mmssb.github.io/windows-org-policy-remover/) • [Features](#-features) • [Quick Start](#-quick-start) • [What It Cleans](#-what-it-cleans) • [Verification](#-verification) • [Limitations](#-important-limitations)

</div>

---

> [!WARNING]
> **Personal Devices Only:** This utility is intended strictly for personal PCs where signing into a work or school account (Microsoft 365, Teams, Outlook) left behind unwanted browser or system limits. **Do not** run this on a company-owned or school-issued computer.

---

## ✨ Features

* 🔍 **Smart Enrollment Scanner** — Queries `dsregcmd` and Windows MDM enrollment keys to detect active Entra ID (Azure AD) tenants and Domain joins.
* 🧹 **Targeted Policy Cleanup** — Automatically detects and removes residual policy locks across **Microsoft Edge**, **Google Chrome**, and **Windows**.
* 🛡️ **Interactive Safety Prompt** — Displays a full scan report first and waits for your explicit `Y/N` confirmation before modifying the registry.
* ⚡ **Instant Policy Refresh** — Safely closes active browser processes to unlock cache files and forces an immediate `gpupdate /force`.
* 📦 **Zero Dependencies** — Pure native Windows Batch script; no Python, PowerShell modules, or third-party tools required.

---

## 🚀 Quick Start

1. **Download the Script**
   Grab `Remove_Org_Policies.bat` directly from the [Releases](https://github.com/MMSSB/windows-org-policy-remover/releases/latest) page or clone the repository:
   ```bash
   git clone https://github.com/MMSSB/windows-org-policy-remover.git
   ```

2. **Run as Administrator**
   Right-click `Remove_Org_Policies.bat` and select **Run as administrator**.

3. **Review & Confirm**
   * Inspect **Step 1** (Connected Organizations) and **Step 2** (Detected Policies) in the terminal.
   * Type `Y` and press **Enter** to purge the detected restrictions.

4. **Reboot**
   Restart your PC so Windows clears all cached system policies.

---

## 🗂️ What It Cleans

| Target | Registry Hive / Action | Purpose |
| :--- | :--- | :--- |
| **Microsoft Edge** | `HKLM\...\Policies\Microsoft\Edge`<br>`HKCU\...\Policies\Microsoft\Edge` | Removes *"Managed by your organization"* and unlocks restricted browser features. |
| **Google Chrome** | `HKLM\...\Policies\Google\Chrome`<br>`HKCU\...\Policies\Google\Chrome` | Clears enterprise extension locks and browser policy overrides. |
| **Windows System** | `DataCollection`, `WindowsUpdate`,<br>`Personalization`, `PushNotifications` | Restores user control over telemetry, updates, lock screen, and notifications. |
| **Policy Cache** | `gpupdate /force` | Forces Windows to immediately drop old Group Policy objects. |

---

## ✅ Verification

After restarting your computer, open your browser and visit the internal policy pages to confirm everything is clear:

* **Microsoft Edge:** `edge://policy`
* **Google Chrome:** `chrome://policy`

Both pages should now display **`No policies set`**.

---

## ⚠️ Important Limitations

> [!IMPORTANT]
> **Active Account Links:** Windows protects active Work/School account connections at the OS level so scripts cannot silently disconnect them. If **Step 1** of the scan displays a `TenantName` or `UPN`, disconnect it manually so Windows doesn't re-download the policies:
> 1. Open **Settings** (`Win + I`) → **Accounts** → **Access work or school**
> 2. Select the organization account and click **Disconnect**

* **Windows Autopilot:** If your motherboard's hardware ID is registered in a company's **Windows Autopilot** database, local registry edits cannot unenroll the device. Only the organization's IT administrator can release the serial number from Microsoft Intune.

---

## 📄 License

Distributed under the **MIT License**. See [`LICENSE`](LICENSE) for more information.
