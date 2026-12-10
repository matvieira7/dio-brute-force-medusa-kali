# Evidências e Capturas de Tela

Esta pasta é destinada ao armazenamento das capturas de tela geradas durante a execução do laboratório no VirtualBox (Kali Linux + Metasploitable 2 / DVWA).

## Sugestão de organização dos arquivos

1. `01-topologia-virtualbox.png` — Configuração das interfaces de rede **Host-Only** nas duas VMs.
2. `02-nmap-recon.png` — Saída do `nmap -sV -sC` identificando portas `21/tcp`, `80/tcp`, `139/tcp` e `445/tcp`.
3. `03-medusa-ftp.png` — Execução do `medusa -M ftp` com descoberta de credencial válida e login confirmado via cliente `ftp`.
4. `04-medusa-dvwa.png` — Execução do `medusa -M web-form` no formulário do DVWA.
5. `05-smb-enum-spray.png` — Enumeração de usuários com `enum4linux` seguida do Password Spraying com `medusa -M smbnt`.
6. `06-logs-mitigacao.png` — Inspeção de logs (`/var/log/vsftpd.log` ou `fail2ban-client status`) após aplicar as regras de bloqueio.
