# bash_projects

**365 days of Bash** — one small Bash project pushed every day, from 2026-12-06 to 2027-12-05.

`██░░░░░░░░░░░░░░░░░░░░░░░░░░░░` **28/365** projects published

Each folder is a self-contained project with its own `README.md` and script.

```bash
cd <project_name>
chmod +x *.sh
./<script>.sh
```

## Projects (newest first)

| Day | Date | Project | Description |
|---|---|---|---|
| 28 | 2027-01-02 | [reverse_shell_generator](./reverse_shell_generator) | Print reverse-shell one-liners for your IP/port (pentest cheat sheet). |
| 27 | 2027-01-01 | [cewl_lite](./cewl_lite) | Build a wordlist from the words on a web page. |
| 26 | 2026-12-31 | [wordlist_mutator](./wordlist_mutator) | Generate common password mutations from base words (CTF). |
| 25 | 2026-12-30 | [string_extractor](./string_extractor) | Pull URLs, emails and base64 blobs out of a file. |
| 24 | 2026-12-29 | [ctf_file_recon](./ctf_file_recon) | Run file, strings, exiftool and binwalk on a challenge file. |
| 23 | 2026-12-28 | [flag_finder](./flag_finder) | Recursively search files for CTF flag patterns. |
| 22 | 2026-12-27 | [jwt_decoder](./jwt_decoder) | Decode the header and payload of a JWT (no verify). |
| 21 | 2026-12-26 | [multi_decoder](./multi_decoder) | Try base64/base32/hex/rot13 decodes on a blob (CTF). |
| 20 | 2026-12-25 | [xor_bruteforce](./xor_bruteforce) | Single-byte XOR brute force (CTF crypto). |
| 19 | 2026-12-24 | [caesar_bruteforce](./caesar_bruteforce) | Try all 25 Caesar shifts on a ciphertext (CTF crypto). |
| 18 | 2026-12-23 | [zip_password_cracker](./zip_password_cracker) | Dictionary attack on a password-protected zip (CTF). |
| 17 | 2026-12-22 | [hash_cracker](./hash_cracker) | Dictionary attack on an unsalted MD5/SHA hash (CTF). |
| 16 | 2026-12-21 | [hash_identifier](./hash_identifier) | Guess a hash type from its length and characters. |
| 15 | 2026-12-20 | [cert_expiry_monitor](./cert_expiry_monitor) | Warn if any of your domains' certs expire within N days. |
| 14 | 2026-12-19 | [ssl_cert_info](./ssl_cert_info) | Show a server's TLS certificate details and expiry. |
| 13 | 2026-12-18 | [whois_lookup](./whois_lookup) | Quick WHOIS summary for a domain. |
| 12 | 2026-12-17 | [url_fuzzer](./url_fuzzer) | Fuzz a URL where FUZZ is replaced by each wordlist entry. |
| 11 | 2026-12-16 | [subdomain_enum](./subdomain_enum) | Resolve subdomains from a wordlist against a domain. |
| 10 | 2026-12-15 | [dir_bruteforce](./dir_bruteforce) | Directory brute-forcer using curl and a wordlist. |
| 9 | 2026-12-14 | [robots_sitemap_check](./robots_sitemap_check) | Fetch robots.txt and sitemap.xml for recon. |
| 8 | 2026-12-13 | [http_methods_check](./http_methods_check) | Check which HTTP methods a server allows. |
| 7 | 2026-12-12 | [http_header_inspector](./http_header_inspector) | Fetch a URL and check for missing security headers. |
| 6 | 2026-12-11 | [host_discovery_arp](./host_discovery_arp) | List live hosts on your local LAN via the ARP table. |
| 5 | 2026-12-10 | [banner_grabber](./banner_grabber) | Grab the service banner from an open port. |
| 4 | 2026-12-09 | [ping_sweep](./ping_sweep) | Find live hosts on a /24 subnet. |
| 3 | 2026-12-08 | [tcp_port_scanner](./tcp_port_scanner) | Pure-bash TCP port scanner using /dev/tcp (no nmap needed). |
| 2 | 2026-12-07 | [snake_game](./snake_game) | A tiny terminal snake game. Eat the * to grow; don't hit walls or yourself. |
| 1 | 2026-12-06 | [hello_world](./hello_world) | The classic first script, with your name. |

---
*This README is generated automatically by the publisher. Edits made here will be overwritten.*
