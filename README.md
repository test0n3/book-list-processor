# Script Book List Processor

Small script to clean the titles of a list made with:

```console
eza -1 >> books_list.txt
```

Content of file is like:

```txt
01_dnie.pdf
books
bruno_4.3.0_x86_64_linux.rpm
chatgpt.x86_64.rpm
dbeaver-ce-26.2.3-linux-x86_64.rpm
Fedora-Cosmic
Fedora-LXQt
Fedora-Workstation-43-1.6-x86_64-CHECKSUM
Fedora-Workstation-Live-43-1.6.x86_64.iso
FiraMono.zip
jetbrains-toolbox-3.9.0.88839.tar.gz
jetbrains-toolbox-3.9.0.88839.tar.gz.sha256
kali-linux-2026.1-installer-amd64.iso
kali-linux-2026.1-installer-amd64.iso.torrent
kali-linux-2026.1-virtualbox-amd64.7z
kali-linux-2026.1-virtualbox-amd64.7z.torrent
lazygit_0.66.2_linux_x86_64.tar.gz
MEGA-RECOVERYKEY.txt
megasync-Fedora_45.x86_64.rpm
mise.toml
pop-os_22.04_amd64_intel_58.iso.sha256
proton_2FA_recovery_codes.txt
stitch_job_application_tracker
stitch_job_application_tracker.zip
vivaldi-stable-8.2.4133.91-1.x86_64.rpm
```

The purpose is to clean the **input text file** by removing file extensions and duplicate titles. Include subdirectories in the list because they may contain audiobook or video files for a book; do not filter directory entries out.

copilot --resume=85838174-196f-49d9-81de-0aec7eef5cae
