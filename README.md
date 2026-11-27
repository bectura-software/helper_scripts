# Helper-Scripts 💻

[English](#english) | [Deutsch](#deutsch)

---

<a name="english"></a>
## 🇬🇧 English: Helper-Scripts
A collection of useful automation scripts and tools for everyday tasks.

![Windows](https://img.shields.io/badge/Windows-10%2F11%20%2F%20Server-lightgrey)
![Language](https://img.shields.io/badge/Language-Batch%2FPowerShell-blue)
![License](https://img.shields.io/badge/license-MIT-green)

### About
This repository contains a curated selection of scripts designed to simplify administrative Windows tasks, automate workflows, and improve system maintenance efficiency. From backup solutions to small system tools—all scripts are **minimalist, reliable, and require no external dependencies**.

### Included Scripts & Templates
| Script / Template | Description | Type |
| :--- | :--- | :--- |
| `Multi_Source_Zipper.bat` | High-performance multi-folder backup engine using Robocopy. Optimized for Samba/NAS shares, features an automated array loop, and contains a dynamic ANSI color UI. | Batch |
| `Single_Source_Zipper.bat` | Compresses a complete source directory into a timestamped ZIP file archive using Windows' native `tar.exe` utility. | Batch |
| `zipper_cleaner.ps1` | PowerShell maintenance script that scans for ZIP files, sorts them by age, and automatically deletes the oldest files to retain exactly 5 copies. | PowerShell |
| `Zipper_Cleaner.xml` | Task Scheduler XML template to automate the execution of the `zipper_cleaner.ps1` PowerShell script on user logon and daily intervals. | XML (Task) |
| `Source_Zipper.xml` | Task Scheduler XML template to automate the execution of the main backup engine on user logon and daily intervals. | XML (Task) |

### Usage
1. Clone the repository or download as a ZIP archive.
2. Navigate to the desired script or template directory.
3. Open the `.bat` or `.ps1` files in a text editor to customize configuration variables like `SOURCE`, `TARGET_FOLDER`, or `FOLDER_LIST`.
4. To automate tasks, open Windows Task Scheduler, click **Import Task...**, choose either `Zipper_Cleaner.xml` or `Source_Zipper.xml`, and update the file paths and folders under the **Actions** tab.

---

<a name="deutsch"></a>
## 🇩🇪 Deutsch: Helper-Scripts
Eine Sammlung nützlicher Automatisierungsskripte und Hilfsmittel für den Alltag.

### Über das Projekt
Dieses Repository enthält eine kuratierte Auswahl an Skripten, die entwickelt wurden, um administrative Aufgaben unter Windows zu vereinfachen, Arbeitsabläufe zu automatisieren und die Systemwartung effizienter zu gestalten. Alle Skripte sind **minimalistisch, zuverlässig und benötigen keine externen Abhängigkeiten**.

### Enthaltene Skripte & Templates
| Skript / Template | Beschreibung | Typ |
| :--- | :--- | :--- |
| `Multi_Source_Zipper.bat` | Hochleistungs-Backup-Engine für mehrere Quellordner via Robocopy. Optimiert für Samba/NAS-Freigaben, mit automatisierter Schleife und ANSI-Farboberfläche.] | Batch |
| `Single_Source_Zipper.bat` | Komprimiert ein definiertes Quellverzeichnis mittels des Windows-eigenen `tar.exe`-Befehls in eine zeitgestempelte ZIP-Datei. | Batch |
| `zipper_cleaner.ps1` | PowerShell-Wartungsskript, das ZIP-Dateien nach Erstelldatum sortiert und die ältesten löscht, um exakt 5 Backups aufzubewahren. | PowerShell |
| `Zipper_Cleaner.xml` | Windows Aufgabenplanung-Template, um das PowerShell-Bereinigungsskript (`zipper_cleaner.ps1`) bei Anmeldung und täglich automatisiert auszuführen. | XML (Task) |
| `Source_Zipper.xml` | Windows Aufgabenplanung-Template, um die Backup-Ausführung bei Anmeldung und täglich automatisiert anzustoßen. | XML (Task) |

### Nutzung
1. Repository klonen oder als ZIP-Archiv herunterladen.
2. Navigiere zum gewünschten Skript- oder Template-Ordner.
3. Öffne die `.bat` oder `.ps1` Dateien in einem Texteditor, um Pfade wie `SOURCE`, `TARGET_FOLDER` oder `FOLDER_LIST` in der Benutzerkonfiguration anzupassen.,
4. Zur Automatisierung die Windows-Aufgabenplanung öffnen, auf **Aufgabe importieren...** klicken, die Datei `Zipper_Cleaner.xml` oder `Source_Zipper.xml` auswählen und die Ausführungspfade unter dem Reiter **Aktionen** anpassen.

---

## 🤝 Contributing / Mitwirken
Feedback, Pull Requests, and Issues are welcome! / Über Pull Requests und Issues freue ich mich jederzeit!

## 📜 License / Lizenz
This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for details. / Dieses Projekt steht unter der **MIT-Lizenz**. Siehe [LICENSE](LICENSE) für weitere Details.
