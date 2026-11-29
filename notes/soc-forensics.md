# SOC / Forensics notes

## Wireshark (PCAP)
- http                         # display filter: show only HTTP traffic
- Right-click packet -> Follow -> HTTP Stream   # read full request + response body
- File -> Export Objects -> HTTP               # save files transferred in the capture

## Malware triage
- 4D 5A = "MZ"                 # first bytes of every Windows PE / .exe
- CyberChef: Find/Replace (_ -> empty) -> From Hex -> SHA2-256   # rebuild a hidden exe + hash it
- Hash lengths (hex): MD5=32, SHA1=40, SHA256=64, SHA512=128
- LOLBin = legit signed Windows binary abused for stealthy execution (e.g. RegSvcs.exe)
- Process hollowing: inject malware into a trusted process so EDR sees a legit binary

