# 📝 Vulnerable Notes: a deliberately insecure Rails app

Vulnerable Notes is a small notes-sharing web app built with **Ruby on Rails 8** and **SQLite**.
It contains **6 intentional security vulnerabilities** for local penetration-testing practice.

> ⚠️ **WARNING:** This application is insecure on purpose.
> Run it **only on your own machine (localhost)** or in an isolated VM.
> **Never** deploy it to a server or expose it to the internet or a shared network.

---

## Features

- Sign up / log in / log out
- Create, edit and delete notes, and mark each one **private** or **public**
- Comment on notes
- Edit your profile (email, bio, password)
- Download shared team documents
- Admin dashboard (admins only)

---

## Requirements

| Tool    | Version                                       |
|---------|-----------------------------------------------|
| Ruby    | 3.4.x (see `.ruby-version`)                   |
| Bundler | 2.x or newer (`gem install bundler`)          |
| SQLite  | 3.x (preinstalled on macOS and most Linux distros) |

You do **not** need to install Rails globally. Bundler installs it.

Install Ruby with a version manager, for example:

```bash
# macOS (Homebrew + rbenv)
brew install rbenv ruby-build
rbenv install 3.4.13
rbenv local 3.4.13

# Ubuntu / Debian
sudo apt install -y build-essential libsqlite3-dev libyaml-dev
# then install Ruby 3.4 via rbenv, asdf or mise
```

---

## Run it locally

```bash
# 1. Go into the project folder
cd vulnerable-notes

# 2. Install gems
bundle install

# 3. Create the SQLite database, run migrations and load demo data
bin/rails db:setup

# 4. Start the server (binds to 127.0.0.1 only)
bin/rails server
```

Then open **http://localhost:3000** in your browser.

To stop the server, press `Ctrl+C`.

### Reset everything back to a clean state

```bash
bin/rails db:reset
```

### Running inside a VM and connecting from the host?

```bash
bin/rails server -b 0.0.0.0
```

You will also need to allow the host name in `config/environments/development.rb`
(for example `config.hosts.clear`). Do this only on an isolated, host-only network.

---

## Demo accounts

| Username | Password   | Role   |
|----------|------------|--------|
| alice    | alice123   | Member |
| bob      | bob123     | Member |
| admin    | *(secret)* | Admin. Getting in is part of the challenge 😉 |

You can also register your own account at `/signup`.

---

## The challenge: find 6 vulnerabilities

The app contains **6 vulnerabilities**. Find and exploit all of them.
Some of them hide a secret string in the format `FLAG{...}`. **You must retrieve those
flags.** A flag can only be obtained by actually exploiting the vulnerability.

| # | Category                       | Hint |
|---|--------------------------------|------|
| 1 | Injection                      | Do you really need the admin's password to log in? |
| 2 | Cross-Site Scripting (XSS)     | The comment box says "basic HTML formatting allowed"... |
| 3 | Broken Access Control (IDOR)   | Note URLs contain numbers. What do other numbers show? |
| 4 | Mass Assignment                | The profile form has 3 fields. Does the server accept only 3? |
| 5 | Cross-Site Request Forgery     | Can another website change your profile while you're logged in? |
| 6 | Path Traversal                 | What else can the document downloader reach besides `shared_docs/`? |

### Rules: what to submit

There are **3 flags** in total. For **each** of the 6 vulnerabilities, submit:

1. **Proof of exploitation:**
   - **#1, #3, #4, #6:** the `FLAG{...}` string you retrieved.
     (#1 and #4 lead to the same flag, so for those also explain which technique you used.)
   - **#2 (XSS) and #5 (CSRF):** these have no flag, because they run in the victim's browser.
     Submit a **screenshot** showing the result (for example a JavaScript `alert` popup for XSS,
     or a profile changed by your attacker page for CSRF).
2. **The exact request or payload** you used (URL, form values or a Burp/curl request).
3. **A short explanation** of the root cause and how to fix it.

A finding counts only when it includes proof. A flag without the payload that produced it doesn't count.

### Useful tools

- Browser DevTools
- [Burp Suite Community](https://portswigger.net/burp/communitydownload) or [OWASP ZAP](https://www.zaproxy.org/)
- `curl`
- `sqlmap` (optional)
- `python3 -m http.server 8000` (to host your own "attacker" page for the CSRF test)

Full answers live in **`SOLUTIONS.md`**. Don't open it until you've tried! 🙂

---

## Project layout (for code review / white-box testing)

```
app/controllers/   sessions, users, notes, comments, documents, admin
app/views/         ERB templates (layout has inline CSS)
db/seeds.rb        demo users, notes and comments
shared_docs/       files served by the document downloader
```
