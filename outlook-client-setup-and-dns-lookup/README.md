# Microsoft Outlook Configuration & Mail Server Lookup SOP

## Objective
Standard Operating Procedure (SOP) for Level 1 IT Support to configure corporate email accounts in the Microsoft Outlook desktop client, verify DNS mail records when Autodiscover fails, and resolve common send/receive errors.

---

## Phase 1: Mail Server Discovery (DNS Lookup)
When setting up a custom domain email manually or troubleshooting Autodiscover failures, verify the domain's mail servers using Command Prompt (`cmd`) or PowerShell before configuring the client.

### 1. Check MX (Mail Exchanger) Records
Run `nslookup` to identify which mail host handles incoming mail for the domain:

```cmd
nslookup -type=mx exampledomain.com.my
```

* **Sample Output:**
  ```text
  Non-authoritative answer:
  exampledomain.com.my MX preference = 0, mail exchanger = mail.exampledomain.com.my
  ```
* **What it tells you:** Incoming mail for `@exampledomain.com.my` is routed to `mail.exampledomain.com.my` (often also used for outgoing SMTP on standard hosting/cPanel setups, subject to provider confirmation).

### 2. Check Autodiscover Records
Test Autodiscover resolution before falling back to manual configuration:

```cmd
nslookup autodiscover.exampledomain.com.my
```

* **Sample Output (when resolving to a mail/web host IP):**
  ```text
  Non-authoritative answer:
  Name:    autodiscover.exampledomain.com.my
  Address: 203.0.113.20
  ```
* **Fallback Note:** If Autodiscover does not resolve or Outlook cannot auto-detect settings, proceed with manual IMAP/POP and SMTP setup using the verified mail server hostname.

---

## Phase 2: Standard Server Port & Encryption Reference

| Protocol | Server Type | Common Port | Encryption | Use Case |
| :--- | :--- | :--- | :--- | :--- |
| **Exchange / M365** | Modern Auth (OAuth) | 443 | TLS / HTTPS | Standard corporate accounts (syncs mail, calendar, contacts) |
| **IMAP** | Incoming Mail | 993 (or 143) | SSL/TLS (or STARTTLS) | Multi-device folder sync when Exchange is unavailable |
| **POP3** | Incoming Mail | 995 | SSL/TLS | Single-device/local mail download |
| **SMTP** | Outgoing Mail | 587 (or 465) | STARTTLS / SSL/TLS | Sending outbound mail (requires outgoing authentication) |

---

## Phase 3: Outlook Desktop Client Setup

### Method A: Automated Setup (Microsoft 365 / Exchange)
1. Open **Control Panel** > **Mail (Microsoft Outlook)** > **Show Profiles** > **Add**.
2. Enter a profile name (e.g., `Corporate_Profile`) and click **OK**.
3. Enter the user's **Name**, **Email Address**, and **Password**, then click **Next**.
4. Complete Multi-Factor Authentication (MFA) when prompted.
5. Click **Finish** and launch Outlook to confirm folder synchronization.

### Method B: Manual Setup (IMAP/POP + SMTP)
1. Open **Outlook** > **File** > **Add Account**.
2. Enter the user's email address (e.g., `user@exampledomain.com.my`), select **Advanced options**, check **Let me set up my account manually**, and click **Connect**.
3. Choose **IMAP** (recommended for multi-device sync) or **POP**.
4. Enter the mail server and port settings:
   * **Incoming mail server:** `mail.exampledomain.com.my` | **Port:** `993` (IMAP) or `995` (POP) | **Encryption:** `SSL/TLS`
   * **Outgoing mail server:** `mail.exampledomain.com.my` | **Port:** `587` (or `465`) | **Encryption:** `STARTTLS` (or `SSL/TLS`)
5. Ensure **My outgoing (SMTP) server requires authentication** is enabled using the account credentials.
6. Click **Next**, enter the password, and send/receive a test message to verify delivery and folder sync.

---

## Phase 4: Common L1 Troubleshooting Checklist
* **Emails Stuck in Outbox / Send Failure:** Check **Account Settings** > **Server Settings** > **Outgoing mail** to confirm SMTP port (`587`/`465`), encryption, and **My outgoing (SMTP) server requires authentication** match the mail provider's specs.
* **Repeated Password Prompts:** Remove stale cached credentials in **Control Panel** > **Credential Manager** > **Windows Credentials** (such as old `MicrosoftOffice16` or `Outlook` entries) and sign in again.
* **Corrupted Offline Cache (`.ost`):** Close Outlook completely, open `%localappdata%\Microsoft\Outlook\`, rename the affected `.ost` file to `.ost.old`, and reopen Outlook so it rebuilds a fresh cache.
