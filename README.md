
<div align="center">

# Windows Product Key Finder

### A Simple Windows Batch Utility

<p>
  <b>Retrieve your Windows product key from the registry and automatically copy it to your clipboard.</b>
</p>

</div>

---

## 📌 Registry Location

The utility checks the following registry location:

```text
HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SoftwareProtectionPlatform
```

**Registry Value:**

```text
BackupProductKeyDefault
```

## 🚀 How to Use

1. Download or clone this repository.
2. Run `WindowsProductKeyFinder.bat`.
3. Approve the Administrator permission prompt when it opens.
4. The utility will retrieve the registry value.
5. If found, the product key will automatically be copied to your clipboard.

## 💻 Requirements

- Windows 7 / 8 / 10 (some) / Windows 11

## ⚠️ Disclaimer

This utility only reads the `BackupProductKeyDefault` registry value.

The registry value may not exist on every Windows installation and may not represent the currently installed or activated Windows product key.

This tool does not generate, modify, or activate Windows product keys.

## 👨‍💻 Author

**Renjith Rajan**

M4Mallu @ GitHub

---

<div align="center">

### ⭐ If you find this utility useful, consider giving the repository a star!

**Made with ❤️ by <a href="https://github.com/M4Mallu" target="_blank">Renjith Rajan</a>**

</div>
