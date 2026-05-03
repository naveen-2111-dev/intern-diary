# 📘 Internship Diary Fetcher

A simple and efficient script to fetch **all your physical internship diary entries** from the InternYet API and store them locally.

---

## 🚀 Features

* 🔐 Secure login with your credentials
* 📄 Automatically fetches **all paginated diary entries**
* ⚡ Fast and lightweight (Bash + curl + jq)
* 📦 Outputs all data into a single JSON file
* 🧹 Cleans up temporary files automatically

---

## 📥 Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/naveen-2111-dev/intern-diary.git
cd intern-diary
```

---

## ⚙️ Prerequisites

Make sure you have **jq** installed (required for JSON parsing).

### 🪟 Windows (using Chocolatey)

```bash
choco install jq
```

### 🐧 Linux

```bash
sudo apt update
sudo apt install jq
```

### 🍎 macOS (using Homebrew)

```bash
brew install jq
```

---

## ▶️ Usage

### 🪟 Windows (Git Bash / WSL)

```bash
bash ./get-diary.sh
```

### 🐧 Linux & 🍎 macOS

```bash
chmod +x get-diary.sh
./get-diary.sh
```

---

## 🔐 How It Works

1. Prompts for your:

   * 📧 Email
   * 🔑 Password

2. Logs into the API securely

3. Fetches all diary pages automatically

4. Merges all entries into one file

---

## 📂 Output

After successful execution, you’ll get:

```
all_diaries.json
```

This file contains **all your internship diary entries** in structured JSON format.

---

## 📝 Example Data Structure

```json
{
  "id": 2929124,
  "date": "2026-04-02",
  "description": "Learned Redux Toolkit...",
  "hours": 7,
  "learnings": "Redux Toolkit reduces boilerplate...",
  "blockers": "Confusion about immutability..."
}
```

---

## ⚠️ Important Notes

* Make sure your credentials are correct
* Do **not** share your `cookies.txt` or output files publicly
* Requires active internet connection
* Works best in **Git Bash / WSL / Linux shell**

---

## 🛠️ Troubleshooting

### ❌ `jq: command not found`

Install jq using the instructions above.

---

### ❌ Login fails

* Double-check email/password
* Ensure API is reachable

---

### ❌ Empty output (`[]`)

* Likely authentication issue
* Check if cookies are properly set

---

## ⭐ Support

If this project helped you, please consider giving it a **star ⭐ on GitHub** — it really motivates and helps to create more!
