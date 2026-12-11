# Microsoft Outlook Level 1 Troubleshooting Playbook (Detailed Edition)

A practical reference guide for Level 1 IT Support covering common Microsoft Outlook desktop issues, likely causes, detailed menu paths/commands, verification steps, and ticket resolution notes.

---

## 1. Outlook Search Not Returning Results / Missing Recent Emails

* **Symptom:** Searching in Outlook returns no results, old results only, or incomplete items.
* **Likely Causes:** Corrupted Windows Search index, Outlook excluded from indexed locations, or a stopped/paused Windows Search service.
* **Resolution Steps:**
  1. **Verify Indexed Locations:** Open Outlook and go to **File > Options > Search > Indexing Options...** Ensure **Microsoft Outlook** is listed under **Included Locations**. (If missing, click **Modify**, check **Microsoft Outlook**, and click **OK**).
  2. **Rebuild the Search Index:** Inside **Indexing Options**, click **Advanced**, open the **Index Settings** tab, and click **Rebuild** under **Troubleshooting**. Click **OK** to confirm (indexing runs in the background while Outlook stays usable).
  3. **Restart the Windows Search Service:** Press `Win + R`, type `services.msc`, and press **Enter**. Scroll to **Windows Search**, right-click it, and select **Restart** (or **Start** if stopped). Confirm **Startup Type** is set to **Automatic (Delayed Start)**.
  4. **Verification:** Reopen **Indexing Options** and confirm the status shows items actively indexing or **Indexing complete**, then test searching a known recent email subject.
* **Ticket Resolution Note:** Verified Microsoft Outlook in Windows Indexing Options, initiated search index rebuild, and restarted the Windows Search service; confirmed search results return recent emails.

---

## 2. Emails Stuck in Outbox / Send & Receive Failures

* **Symptom:** Outbound emails remain stuck in the **Outbox** or send/receive fails with server or authentication errors.
* **Likely Causes:** Network/VPN interruption, Work Offline mode enabled, incorrect SMTP port/encryption settings, disabled SMTP authentication, or expired credentials.
* **Resolution Steps:**
  1. **Check Network & Offline Mode:** Confirm active LAN, Wi-Fi, or corporate VPN connectivity. In Outlook, open the **Send / Receive** tab and ensure **Work Offline** is **not** highlighted (and the bottom status bar shows **Connected** rather than **Working Offline**).
  2. **Verify Outgoing Server & Authentication Settings:** Go to **File > Account Settings > Account Settings...** Select the affected email account and click **Change** (or **Repair** / **Server Settings**).
     * Confirm the **Outgoing mail server (SMTP)** hostname, port (`587` for STARTTLS or `465` for SSL/TLS), and encryption method match the mail provider's specs.
     * Under **More Settings > Outgoing Server** (or **Outgoing mail** settings), ensure **My outgoing (SMTP) server requires authentication** is checked and set to **Use same settings as my incoming mail server**.
  3. **Flush & Re-trigger Send/Receive:** Open the **Outbox** folder, temporarily move any oversized stuck message to **Drafts** if blocking the queue, then press `F9` (or click **Send/Receive All Folders**).
  4. **Verification:** Send a plain-text test email to a known address and confirm it leaves **Outbox**, appears in **Sent Items**, and shows no errors in **Send/Receive Progress**.
* **Ticket Resolution Note:** Confirmed network connectivity and active online status, verified outgoing SMTP server/authentication settings, and triggered Send/Receive; confirmed test email delivered from Outbox.

---

## 3. Repeated Password Prompts / Authentication Loops

* **Symptom:** Outlook repeatedly prompts for credentials or fails to authenticate despite entering the correct password.
* **Likely Causes:** Stale or conflicting cached credentials in Windows Credential Manager, expired Modern Authentication token, or a damaged Outlook profile session.
* **Resolution Steps:**
  1. **Close Outlook & Terminate Background Processes:** Close Outlook, press `Ctrl + Shift + Esc` to open **Task Manager**, and end any remaining `OUTLOOK.EXE` processes.
  2. **Clear Cached Windows Credentials:** Open **Control Panel > Credential Manager > Windows Credentials**. Expand and click **Remove** on any entries starting with `MicrosoftOffice16_Data`, `MicrosoftOffice15_Data`, `Outlook`, or `msteams` / `ADAL` tied to the user's account.
  3. **Re-authenticate Account:** Reopen Outlook, enter the user's password, and complete the Multi-Factor Authentication (MFA) prompt when requested.
  4. **Fallback — Recreate Outlook Profile:** If prompts continue, close Outlook, open **Control Panel > Mail (Microsoft Outlook) > Show Profiles**, click **Add**, create a new profile (e.g., `Outlook_New`), complete initial sign-in, and select **Always use this profile**.
  5. **Verification:** Close and reopen Outlook once more to confirm it loads the mailbox directly without re-prompting for credentials.
* **Ticket Resolution Note:** Terminated background Outlook processes, cleared stale tokens in Windows Credential Manager, and completed fresh MFA sign-in; confirmed prompt-free Outlook startup.

---

## 4. Outlook Crashing, Freezing, or Failing to Start

* **Symptom:** Outlook freezes on the splash screen, crashes during normal use, or closes immediately after launching.
* **Likely Causes:** Faulty third-party COM add-in, corrupted navigation pane settings, damaged Office installation files, or outdated Office build.
* **Resolution Steps:**
  1. **Test in Safe Mode:** Close Outlook, press `Win + R`, type `outlook.exe /safe`, and press **Enter** (select the default profile if prompted).
  2. **Disable Faulty Add-ins:** If Safe Mode opens cleanly, go to **File > Options > Add-ins**. At the bottom next to **Manage: COM Add-ins**, click **Go...**, uncheck non-essential or recently added third-party add-ins, and click **OK**. Restart Outlook normally.
  3. **Reset Navigation Pane (If Still Crashing on Launch):** Press `Win + R`, run `outlook.exe /resetnavpane`, and press **Enter**.
  4. **Repair Microsoft Office:** Open **Control Panel > Programs and Features**, select **Microsoft 365** / **Microsoft Office**, click **Change**, and run **Quick Repair** first (use **Online Repair** if Quick Repair does not resolve the crash).
  5. **Verification:** Launch Outlook normally via the Start menu and navigate across Inbox, Calendar, and Sent Items without freezing or crashing.
* **Ticket Resolution Note:** Isolated crash behavior using `outlook.exe /safe`, disabled conflicting COM add-ins (and ran Office Quick Repair where required); verified stable Outlook launch and navigation.

---

## 5. Corrupted `.pst` Data File or Oversized Mailbox Performance

* **Symptom:** Error messages when opening a `.pst` archive/data file, missing folder contents in an archive, or severe lag when switching folders and opening emails.
* **Likely Causes:** Damaged `.pst` file structure from an ungraceful shutdown or a large `.pst`/`.ost` data file slowing client performance.
* **Resolution Steps:**
  1. **Locate & Back Up the `.pst` File:** In Outlook, go to **File > Account Settings > Account Settings... > Data Files**, note the exact file path of the `.pst` file, and close Outlook completely. Copy the `.pst` file to a backup folder (e.g., `Desktop\PST_Backup`) before running any repair.
  2. **Run the Inbox Repair Tool (`SCANPST.EXE`):** Open File Explorer and navigate to the Office installation directory:
     * `C:\Program Files\Microsoft Office\root\Office16\SCANPST.EXE` (or `C:\Program Files (x86)\Microsoft Office\root\Office16\SCANPST.EXE` for 32-bit Office).
     * Double-click `SCANPST.EXE`, click **Browse** to select the original `.pst` file, and click **Start**. If errors are found, click **Repair** (repeat if errors persist).
  3. **Compact & Archive to Improve Speed:** Reopen Outlook, right-click the archive/data file root folder > **Data File Properties > Advanced > Compact Now**, and move older emails out of active primary folders into an archive `.pst` if the mailbox is near capacity.
  4. **Verification:** Open the repaired `.pst` folders in Outlook and confirm archived messages load without error dialogs or UI lag.
* **Ticket Resolution Note:** Backed up `.pst` file, repaired file structure errors using `SCANPST.EXE`, and compacted data file; confirmed clean folder access and improved client responsiveness.

---

## 6. Large Attachment / Mailbox Quota Blocks

* **Symptom:** Users are blocked from sending emails with large attachments or receive warnings that their mailbox is full / cannot send or receive mail.
* **Likely Causes:** Attachment size exceeds organization/recipient SMTP limits (commonly 20–35 MB) or mailbox storage quota has reached its limit.
* **Resolution Steps:**
  1. **Check Current Mailbox Storage:** Open Outlook and go to **File > Info** to inspect the **Mailbox Cleanup** / storage bar showing remaining free space.
  2. **Use Cloud Links for Large Files:** Upload attachments larger than 20 MB to **OneDrive** or **SharePoint**, set appropriate internal/external sharing permissions, and paste the link into the email instead of attaching the raw file.
  3. **Reclaim Mailbox Space:** Go to **File > Tools > Mailbox Cleanup...** to locate items larger than a set size (e.g., `5000 KB`), archive old emails to a local `.pst` if permitted by company policy, and right-click **Deleted Items > Empty Folder** (after confirming with the user).
  4. **Verification:** Confirm the storage indicator under **File > Info** drops below the warning threshold and test sending the message with the cloud link.
* **Ticket Resolution Note:** Replaced oversized attachment with a OneDrive share link and cleared Deleted Items/oversized mail via Mailbox Cleanup; confirmed storage quota restored and email sent successfully.
