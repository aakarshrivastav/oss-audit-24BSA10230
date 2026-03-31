# Open Source Software Audit Project

## Student Details

- **Name:** Aakarsh Srivastav  
- **Registration Number:** 24BSA10230  
- **Course:** Open Source Software  
- **Submission Date:** 31-03-2026  

---

## Chosen Software

**Git**

Git is a distributed version control system that allows developers to track changes in their code and collaborate efficiently. Unlike traditional centralized systems, Git provides every developer with a complete copy of the repository, making it faster and more reliable.

---

## Project Overview

This project presents a detailed audit of Git as an open-source software. It explores its origin, licensing model, ethical aspects, and its importance in the modern software development ecosystem.

In addition to theoretical concepts, this project includes practical implementation through five shell scripts. These scripts demonstrate real-world Linux operations such as system inspection, package verification, directory auditing, log analysis, and user interaction.

The project provides a balanced understanding of both **open-source philosophy and practical skills**.

---

## Origin and Philosophy

Git was created by **Linus Torvalds in 2005** after issues with a proprietary tool called BitKeeper.

### Key Design Goals:
- High performance  
- Data integrity (SHA-1 hashing)  
- Distributed development  
- Efficient handling of large projects  

Git ensures that every developer has a full copy of the repository, allowing offline work and better collaboration.

---

## License

Git is released under the **GNU General Public License (GPL v2)**.

### Key Features:
- Freedom to use, study, modify, and distribute  
- Modified versions must also remain open-source  

This ensures that Git always remains free and community-driven.

---

## Ethics in Open Source

Open source promotes:
- Transparency  
- Collaboration  
- Faster innovation  

However, it also raises security concerns since code is publicly accessible. Despite this, open-source software is often more secure due to continuous community review and quick bug fixes.

---

## System Footprint

- Installed using package managers like `apt` or `dnf`  
- Main executable: `/usr/bin/git`  
- Data stored in `.git` directory  

### Contains:
- Commit history  
- Branch information  
- Configuration files  
- Metadata  

Git is lightweight and does not run as a background service.

---

## FOSS Ecosystem

Git is widely used with:
- GitHub  
- GitLab  
- Bitbucket  

### Used in:
- DevOps workflows  
- CI/CD pipelines  
- Web development (LAMP stack)  

Git plays a central role in modern collaborative development.

---

## Open Source vs Proprietary

| Feature | Git (Open Source) | BitKeeper (Proprietary) |
|--------|------------------|--------------------------|
| Cost | Free | Paid |
| Source Code | Open | Closed |
| Flexibility | High | Limited |
| Collaboration | Distributed | Centralized |

### Conclusion:
Git is more flexible, transparent, and scalable, making it ideal for modern development.

---

## Shell Script Tasks

### Script 1 — System Identity Report

Displays system details such as:
- OS name  
- Kernel version  
- User  
- Uptime  
- Date & time  

---

### Script 2 — FOSS Package Inspector

- Checks if Git is installed  
- Displays version information  
- Provides software description  

---

### Script 3 — Disk and Permission Auditor

Analyzes directories like:
- /etc  
- /home  
- /var  
- /tmp  
- /usr  

Displays:
- Permissions  
- Ownership  
- Disk usage  

Also checks Git binary location.

---

### Script 4 — Log File Analyzer

- Takes file input and keyword (default: "error")  
- Counts occurrences  
- Displays last matching lines  

---

### Script 5 — Open Source Manifesto Generator

- Takes user input  
- Generates a personalized statement  
- Saves output in a `.txt` file  

---

## How to Run the Scripts

### Step 1: Navigate to project folder

```bash
cd oss-audit-project chmod +x *.sh ./script1.sh
./script2.sh
./script3.sh
./script4.sh logfile.txt
./script5.sh