# Vhostdeck

Pannello di controllo per il tuo server Ubuntu: siti, WordPress, database, posta, DNS, certificati, backup e
firewall, dal browser e dall'iPhone. In 12 lingue.

[Sito](https://vhostdeck.creatived.it/it/) | [English](README.md) | [Versioni](https://github.com/Creativedaniel/vhostdeck/releases)

> **Beta.** Gestisce siti veri tutti i giorni, ma è un programma giovane: provalo su un server nuovo e tieni i tuoi backup.

![Vhostdeck: l'elenco dei siti](docs/panel-it.png)

## Requisiti

| Cosa | Valore |
|---|---|
| Sistema | Ubuntu **24.04** (consigliato) o 22.04, **installazione pulita** |
| RAM | 4 GB consigliati (2 GB senza posta) |
| Disco | 30 GB + siti e caselle |
| Accesso | root via SSH |
| Porte | 22, 53 (DNS), 80, 443, 8443 (pannello), 8444 (webmail), 25, 465, 587, 993 (posta) |

> ⚠️ **Non installarlo sul server dove c'è Plesk**: l'installer si ferma da solo.
> Usa un VPS nuovo e importa i siti con **Importa da Plesk**.

Non serve preparare niente prima: domini, posta e certificati si configurano dopo, dal pannello.
Lo stesso pacchetto va bene per qualsiasi server.

## Installazione

Su un server pulito, come root:

```bash
curl -fsSL https://vhostdeck.creatived.it/get.sh | sudo bash
```

Lo script scarica l'ultima versione da questa pagina, controlla la firma e avvia l'installazione.
Dura 10-15 minuti, non chiede niente e alla fine stampa un indirizzo `https://IP_SERVER:8443/setup?token=…`.

<details><summary>A mano</summary>

```bash
curl -fLO https://github.com/Creativedaniel/vhostdeck/releases/latest/download/vhostdeck.tar.gz
tar xzf vhostdeck.tar.gz && cd vhostdeck && sudo bash install.sh
```
</details>

### Configurazione dal browser

Apri l'indirizzo stampato (il browser avvisa del certificato: è normale, prosegui).

| # | Nella procedura guidata |
|---|---|
| 1 | Nome, email e password per entrare |
| 2 | Nome del pannello e email per gli avvisi (facoltativi) |
| 3 | Nome del server (facoltativo, si cambia quando vuoi) |

Poi la **Home** mostra i **Primi passi**: aggiungi il primo sito, attiva la verifica in due passaggi, certificato per il pannello, backup fuori dal server.

> Link perso? Sul server: `cat /opt/cdpanel/app/storage/app/private/setup.token` e apri `https://IP_SERVER:8443/setup?token=CODICE`.
> Il link smette di funzionare appena l'account è creato.

### Opzioni (non servono)

| Opzione | Effetto |
|---|---|
| `--no-mail` | Niente server di posta (ricordato negli aggiornamenti) |
| `--email a@b.it` | Crea subito l'account e stampa la password, senza procedura guidata |
| `--hostname server.esempio.it` | Nome del server già deciso |
| `--lang it` | Messaggi dell'installer in italiano (di solito lo capisce da solo) |

## Free e Pro

| | Free | Pro (in arrivo) |
|---|---|---|
| Siti sul server | 5 | Illimitati |
| Hosting, WordPress, database, posta, DNS, SSL | Sì | Sì |
| Firewall, Fail2ban, scansione malware, consigli di sicurezza, aggiornamenti | Sì | Sì |
| Backup sul server e ripristino | Sì | Sì |
| App per iPhone | Vedi tutto | Vedi e comandi |
| CPU, memoria e database usati da ogni sito | No | Sì |
| Cloudflare | No | Sì |
| Backup fuori dal server (S3, SFTP, Drive, Dropbox) | No | Sì |
| Aggiornamenti WordPress con ritorno indietro automatico | No | Sì |
| Assistente AI, più utenti e ruoli | No | Sì |

La Free non scade e non vuole nessuna chiave. La Pro non è ancora in vendita: scrivi a info@creatived.it per sapere quando arriva.

## Cosa fa

| Area | Funzioni |
|---|---|
| **Siti e domini** | Crea, alias e www, sospendi, elimina (con backup finale). Scheda del dominio con tutti gli strumenti, spazio diviso per voce e traffico giornaliero |
| **Indirizzo temporaneo** | Ogni sito può avere un indirizzo provvisorio tipo `dominio-it.IP.sslip.io` che funziona subito, con HTTPS, prima di spostare il DNS. Un pulsante fa usare quell'indirizzo a WordPress, PrestaShop o Laravel e un altro li riporta sul dominio vero |
| **Sottodomini** | blog., shop., app.…: ognuno con cartella, PHP, SFTP e certificato propri, elencati sotto il dominio |
| **DNS** | Server DNS del pannello (BIND): zona per ogni dominio, record A, AAAA, CNAME, MX, TXT, SRV, CAA, NS modificabili, record di posta e sottodomini aggiunti da soli, DNS secondario, controllo di dove punta il dominio |
| **Installa app** | WordPress, PrestaShop, Joomla, Drupal e Laravel in un clic: ultima versione ufficiale, database creato da solo, PHP adeguato |
| **Protezione** | Firewall applicativo ModSecurity con regole OWASP (spento, solo segnalazione, blocco) con elenco delle richieste fermate ed esclusione delle regole, protezione hotlink, pagine di errore personalizzate |
| **Hosting e PHP** | PHP 7.4–8.5 per sito, limiti PHP, preset PrestaShop, direttive nginx e PHP aggiuntive (solo quelle sicure), blocco funzioni di sistema |
| **SSL** | HTTPS con Let's Encrypt in un clic (un sito o tutti), da solo sui siti nuovi appena il dominio punta qui, rinnovo automatico, wildcard `*.dominio` (con il DNS qui), certificati caricati, HSTS |
| **Indirizzi** | www / senza www, alias che rimandano al principale, cartelle protette da password, statistiche visite (GoAccess) |
| **App** | Node.js, Python e Laravel Reverb pubblicati su HTTPS con websocket (porta locale) |
| **WordPress** | Elenco di tutti i WordPress con aggiornamenti da fare, accesso admin con un clic, aggiornamenti singoli, di tutti o automatici con backup prima, sicurezza (xmlrpc, PHP in uploads, file sensibili, nomi utente, modifica file, permessi, chiavi), manutenzione, debug, controllo integrità |
| **Copia su un altro sito** | Porta file e database da un sito all'altro (es. staging → sito vero) con backup della destinazione e indirizzi aggiornati |
| **Aggiornamenti del pannello** | Impostazioni → Aggiornamento: carichi lo .zip firmato e il pannello si aggiorna da solo |
| **File manager** | Carica fino a 512 MB, modifica, estrai/comprimi, permessi, scarica |
| **Database** | MariaDB: crea, importa/esporta .sql in modo sicuro, Adminer |
| **Posta** | Caselle con quota, inoltri e catch-all, risposta automatica, spam in Posta indesiderata, DKIM/SPF/DMARC pronti da copiare, webmail Roundcube su `https://server:8444` con filtri e cambio password |
| **Email dei siti** | Ogni sito ha un account di invio suo: firma DKIM solo per il proprio dominio, non può fingersi un altro sito. Credenziali SMTP pronte per Laravel e plugin SMTP |
| **Backup** | Notturni, manuali, ripristino con copia di sicurezza automatica, **copia esterna cifrata** (S3/SFTP), download anche di file grandi |
| **Backup del server** | Ogni notte anche posta, chiavi DKIM, certificati, configurazione e dati del pannello (`/var/backups/cdpanel/_server`); escono dal server solo se la copia esterna è cifrata |
| **Operazioni lunghe** | Copia di staging, importazione da Plesk, ripristino, deploy, scansione e copia esterna girano in sottofondo: una barra in alto mostra avanzamento ed esito |
| **Processi in background** | Code Laravel, Horizon, Reverb, comandi sempre attivi (Supervisor) |
| **Attività pianificate** | Cron con preset e scheduler Laravel |
| **SFTP, Log, Git** | SFTP con password o chiave SSH, tunnel verso il database per TablePlus, log, deploy da Git |
| **App per iPhone** | Collegamento con QR monouso e conferma nel pannello, senza password. Ogni richiesta è firmata dal telefono, le operazioni delicate vogliono Face ID. Pagina **App sul telefono** |
| **Controllo dei siti** | Ogni minuto apre tutti i siti: avvisa quando uno non risponde e quando torna |
| **Importa da Plesk** | File, database, document root, PHP, alias, certificato, attività pianificate (disattivate), caselle con la stessa password, inoltri e messaggi. "Ricopia la posta" dopo il cambio MX |
| **Sicurezza** | 2FA, Fail2ban con elenco IP bloccati e sblocco, firewall con blocco IP, scansione malware, Redis con un utente per sito (credenziali in `.home/redis.env`, chiavi con prefisso obbligatorio), un sito non può leggere i file di un altro neanche con link simbolici |
| **Avvisi email** | Disco pieno, servizio fermo, backup fallito, SSL in scadenza, firewall spento |
| **Monitoraggio** | Grafici di CPU, memoria, disco, rete e carico su 24 ore, 7 giorni e 30 giorni |
| **Utenti e ruoli** | Più amministratori; **Gestore siti** (vede e gestisce solo i siti assegnati, niente pagine del server); **Sola lettura** (vede tutto, non cambia niente) |
| **Lingue** | English, Italiano, Español, Français, Deutsch, Português (Brasil), Nederlands, Polski, Türkçe, Русский, 日本語, 简体中文. Ognuno sceglie la sua nel profilo; la predefinita in Impostazioni |
| **Node.js** | Versioni ufficiali 18–24 per sito, `npm install`, app sempre accesa e pubblicata sul dominio in HTTPS |
| **Docker** | Installazione, container da immagine (porte solo su 127.0.0.1, volumi, variabili), log, pubblicazione su un dominio |
| **Estensioni PHP** | Attiva e spegni le estensioni per ogni versione |
| **SFTP aggiuntivi** | Altri utenti SFTP per lo stesso sito (es. per un collaboratore) |
| **Deploy automatico** | Webhook Git: GitHub/GitLab/Gitea fanno il deploy a ogni push |
| **Posta in più** | Filtri per casella (sempre accetta, blocca, cosa fare con lo spam), liste di distribuzione, antivirus ClamAV (con almeno 3 GB di RAM) |
| **Database da fuori** | Accesso a MariaDB da un IP preciso (firewall aperto solo per quello) |
| **Backup esterni** | Anche Google Drive e Dropbox; modalità incrementale cifrata (restic) |
| **Consulente sicurezza** | Punteggio del server e cose da sistemare, con il pulsante per farlo |
| **Avvisi Telegram** | Gli stessi avvisi delle email, su Telegram |
| **Limiti per sito** | Processi PHP massimi e avviso quando il sito supera lo spazio scelto |
| **Staging** | "Crea copia di staging": file, database e indirizzi aggiornati (WordPress, PrestaShop, Laravel), nascosta ai motori di ricerca, email bloccate (finiscono in `tmp/email-bloccate.log`) |

## Posta: ogni dominio con il suo server

| Record nel DNS del dominio | Valore |
|---|---|
| **MX** `dominio.it` | `mail.dominio.it` (priorità 10) |
| **A** `mail.dominio.it` | IP del server |
| **A** `webmail.dominio.it` | IP del server |
| **TXT** SPF, DKIM, DMARC | quelli mostrati nella pagina Posta del dominio |

Se i nameserver del dominio sono questo server (pagina **DNS**), questi record ci sono già.

Poi, nella pagina **Posta** del dominio, premi **Attiva mail.dominio.it**: il pannello emette il certificato e da quel momento
- i programmi di posta usano `mail.dominio.it` (IMAP 993, SMTP 587);
- la webmail è su `https://webmail.dominio.it`.

Il **nome del server** (Impostazioni → Cambia nome del server) serve solo per il DNS inverso (PTR) dell'IP, che è uno per server. Il nome che dà il provider va bene.

Il provider deve lasciare aperta la **porta 25 in uscita** (alcuni la sbloccano su richiesta).

## DNS: due modi

| Modo | Cosa fai |
|---|---|
| DNS dal registrar (Aruba, Register…) | Copi lì i record della pagina **DNS** del dominio |
| DNS su questo server | Dal registrar imposti i nameserver `ns1.dominio.it` e `ns2.dominio.it` con l'IP del server. Da lì in poi i record si cambiano dal pannello, e puoi avere il certificato wildcard |

Per avere due server DNS veri: **Impostazioni → DNS secondario**.

## Migrare da Plesk

| # | Dove | Cosa |
|---|---|---|
| 1 | Nuovo pannello | **Importa da Plesk → Mostra la chiave** |
| 2 | Server Plesk | Aggiungi la chiave a `/root/.ssh/authorized_keys` (il comando è nella pagina) |
| 3 | Nuovo pannello | Inserisci IP del server Plesk → **Collegati** |
| 4 | Nuovo pannello | **Importa** sito per sito: file, database e configurazione |
| 5 | Il tuo Mac | Prova il sito aggiungendo `IP_NUOVO dominio.it` a `/etc/hosts` |
| 6 | DNS | Punta il dominio al nuovo IP, poi **Emetti certificato** |
| 7 | Posta | Crea le caselle, copia i record DNS mostrati, sposta i messaggi (es. con imapsync o dal programma di posta) |
| 8 | Server Plesk | Togli la chiave; a migrazione finita, spegni e disdici |

## Aggiornare

Due modi, stesso risultato (utenti, siti, caselle e impostazioni restano; prima fa una copia del database del pannello in `/var/lib/cdpanel/`):

| Modo | Come |
|---|---|
| Dal pannello | **Licenza e aggiornamenti**: il pannello trova la nuova versione e la installa con un pulsante |
| Dal terminale | Estrai il `.tar.gz` nuovo e rilancia `bash install.sh` |

Se la prima installazione si era interrotta, rilanciando `bash install.sh` riparte e alla fine stampa una password nuova per l'account già creato.

## Come è fatto

```
Browser ──HTTPS:8443──▶ nginx ──▶ PHP dedicato (utente cdpanel, codice di sola lettura)
                                        │ sudo, solo questo comando
                                        ▼
                         /usr/local/sbin/cdp-agent (root)
                         · elenco chiuso di comandi, argomenti validati
                         · file e PHP dei siti girano come utente del sito
                         · SQL importato con utente limitato e in sandbox
```

| Percorso | Contenuto |
|---|---|
| `/var/www/vhosts/DOMINIO` | File, log e cartelle del sito |
| `/var/vmail/DOMINIO` | Caselle di posta |
| `/var/backups/cdpanel` | Backup dei siti; `_server/` backup del server |
| `/etc/cdpanel` | Configurazione (siti, database registrati, posta) |
| `/var/log/cdpanel` | Registri del pannello |

## Problemi comuni

| Sintomo | Soluzione |
|---|---|
| Password persa | `cd /opt/cdpanel/app && sudo -u cdpanel php artisan cdpanel:admin tua@email` |
| Telefono perso (2FA) | `cd /opt/cdpanel/app && sudo -u cdpanel php artisan cdpanel:2fa-off tua@email` |
| Il pannello non risponde | `systemctl restart cdpanel-fpm nginx` |
| "Apri il pannello con un altro indirizzo" | Hai aperto il pannello con il nome di un sito: usa il nome del server o l'IP |
| Un'operazione resta "in coda" | `supervisorctl restart cdpanel-queue` |
| Le email finiscono in spam | Controlla PTR, SPF, DKIM e DMARC (pagina Posta del dominio) |
| Le email non partono | Il provider blocca la porta 25: chiedi lo sblocco |
| Il cron non manda più l'output via email | Voluto: sendmail è riservato al pannello. Aggiungi in coda al comando `>> /var/www/vhosts/DOMINIO/tmp/cron.log 2>&1` |
| Un modulo contatti non invia | Il mittente deve essere un indirizzo del dominio del sito; metti l'email del visitatore in "Rispondi a" |
| Controllo manuale degli avvisi | `cd /opt/cdpanel/app && sudo -u cdpanel php artisan cdpanel:check --dry` |

## Licenza e sicurezza

Uso gratuito sui tuoi server, anche per lavoro. Non si può rivendere né ridistribuire modificato: vedi [LICENSE.md](LICENSE.md).
Hai trovato un problema di sicurezza? Scrivi a info@creatived.it invece di aprire una segnalazione.
