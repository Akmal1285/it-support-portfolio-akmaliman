# Windows Batch Support Toolkit (L1 Troubleshooting Automation)

A collection of lightweight Windows Batch (`.bat`) scripts built to standardize and speed up common Level 1 IT support tasks, reduce ticket resolution times, and minimize workstation downtime.

## Included Utilities

1. **`1_Network_Reset_and_Test.bat`**
   - **Ticket Scenario:** User reports no internet access, stale DNS records, or IP conflict.
   - **Action:** Flushes DNS resolver cache, releases/renews DHCP lease, and runs a 4-packet ping verification test.
2. **`2_Printer_Spooler_Fix.bat`** *(Run as Administrator)*
   - **Ticket Scenario:** Print jobs stuck in queue or unresponsive local/network printers.
   - **Action:** Stops the Windows Print Spooler service, purges corrupted spool files, and restarts the service cleanly.
3. **`3_Workstation_Quick_Cleanup.bat`**
   - **Ticket Scenario:** Slow browser/app performance or gathering device details for asset/ticket logging.
   - **Action:** Clears user temporary files and outputs Hostname, OS Version, RAM, and BIOS Serial Number directly to the console.

## Usage
1. Download the desired `.bat` script from the `scripts/` folder.
2. Right-click the file and select **Run as administrator** (required for service restarts and network resets).
3. Review the on-screen diagnostic output before closing the ticket.
