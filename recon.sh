#!/bin/bash

domain=$1

echo "[+] Subdomains..."
subfinder -d $domain -silent > subs.txt

echo "[+] Probing..."
httpx -l subs.txt -silent > alive.txt

echo "[+] Crawling..."
katana -list alive.txt -silent > urls.txt

echo "[+] Done"
