# Changelog

## 5.3.7

- HTTPS in one click: one button per site, or one for all of them
- New sites get their Let's Encrypt certificate by themselves, as soon as the domain points to the server
- An alias that points elsewhere no longer blocks the certificate; it is added later on its own
- Uploaded certificates switch to Let's Encrypt before they expire
- Temporary certificates are no longer shown as valid

## 5.3.6

- CPU in the home page and in the phone app is now an average, not the peak caused by opening the page
- The services list uses far less CPU
- Long panel names no longer cover the menu arrow; first steps are readable in dark mode

## 5.3.5

- Subdomains are listed under their main domain, with status, size and direct links, in every list of the panel

## 5.3.4

- On phones the menu starts closed instead of covering the page

## 5.3.3

- Temporary addresses no longer look like a copy of the domain (Chrome showed a warning)
- Mail server installs on servers without IPv6

## 5.3.2

First public release (beta).

- Free edition: up to 5 sites, no time limit, no key
- One-command installer that checks the signature of the package
- Import from Plesk: databases used by subdomains, Laravel sites served through `.htaccess`, PrestaShop rules
- Installs on servers without IPv6
- Notification emails with a clear layout, readable in light and dark mode
