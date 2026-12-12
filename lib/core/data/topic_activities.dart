const topicActivities = <String, List<String>>{
  'what_is_cybersecurity': [
    'List five digital assets you own and rank them by how much losing each would hurt.',
    'Write one sentence defining asset, threat and vulnerability, each with a real example.',
    'Find one recent public data breach and note what was lost and why it mattered.',
  ],
  'cia_triad': [
    'Classify ten of your files or accounts by whether confidentiality, integrity or availability matters most.',
    'Write one real-life incident for each part of the CIA triad.',
    'Turn on encryption or a backup on one personal device and explain which part it supports.',
  ],
  'types_of_cybersecurity': [
    'Draw a small company and label where network, endpoint, application and cloud security apply.',
    'Name one control for each security type that protects your own phone or laptop.',
    'Match five news incidents to the type of security that should have prevented them.',
  ],
  'cybersecurity_threats': [
    'Make a table of five threats with how they work, an example and one defence each.',
    'Study three example phishing messages from a trusted training site and mark the warning signs.',
    'Write a one-page plan for what you would do if ransomware hit your laptop.',
  ],
  'authentication_authorization': [
    'Turn on multi-factor authentication for two of your accounts.',
    'Write a table of three roles in an app and what each is allowed to do.',
    'Explain authentication and authorization in your own words using a building analogy.',
  ],
  'encryption_fundamentals': [
    'Hash two files with sha256sum, change one character in one of them and compare the results.',
    'Draw how HTTPS protects a login from browser to server.',
    'Check a website’s certificate in your browser and note the issuer and expiry date.',
  ],
  'security_policies_risk': [
    'Write a five-rule acceptable-use policy for a small team.',
    'Build a table of five risks with likelihood, impact and treatment (mitigate, transfer, avoid or accept).',
    'Review one policy from your university or workplace and list one gap.',
  ],
  'common_security_technologies': [
    'Check that your device firewall and antivirus are on and note their settings.',
    'Compare a firewall, an IDS and a VPN in a table: purpose, location and example.',
    'Review the Wi-Fi security setting on your own home router.',
  ],
  'password_security': [
    'Install a password manager and move three accounts into it with unique passwords.',
    'Check whether an email address you own appears in a known breach using Have I Been Pwned.',
    'Create a four-word random passphrase and explain why it is strong.',
  ],
  'social_engineering_awareness': [
    'Write three realistic phishing examples and mark the warning signs.',
    'Create a short checklist for verifying a suspicious call or message.',
    'Explain a real social engineering case and what would have stopped it.',
  ],
  'personal_device_security': [
    'Turn on automatic updates, screen lock and device encryption on your phone and laptop.',
    'Review app permissions on your phone and remove one you do not need.',
    'Back up one folder and restore it to prove the backup works.',
  ],
  'net_intro_computer_networks': [
    'Draw your home network with every device and how it connects.',
    'List five services you used today and mark the client and the server in each.',
    'Classify five networks you know as LAN, MAN or WAN.',
  ],
  'net_components': [
    'Find the router, switch or access point at home or campus and note its role.',
    'Build a three-device network with a switch in Cisco Packet Tracer.',
    'Make a table comparing a hub, a switch and a router.',
  ],
  'net_osi_model': [
    'Map ten protocols or devices to their OSI layers.',
    'Follow a web page request through all seven layers and write what happens at each.',
    'Invent a memory phrase for the seven layers and test it on a friend.',
  ],
  'net_tcp_ip_model': [
    'Draw the OSI and TCP/IP models side by side.',
    'Capture a page load in Wireshark and identify the protocol at each layer.',
    'Draw how an HTTP request is encapsulated, with the headers added at each layer.',
  ],
  'net_ipv4_addressing': [
    'Run ipconfig or ip addr and record your IP address, mask and gateway.',
    'Classify ten addresses as public, private, loopback or invalid.',
    'Convert two IPv4 addresses to binary by hand.',
  ],
  'net_subnetting': [
    'Split 192.168.10.0/24 into four equal subnets and list each range.',
    'Calculate hosts, network and broadcast addresses for a /26, a /27 and a /28.',
    'Build your subnets in Packet Tracer and ping between devices.',
  ],
  'net_ipv6_fundamentals': [
    'Find your device’s IPv6 addresses and say which are link-local.',
    'Shorten five long IPv6 addresses using the compression rules.',
    'Compare IPv4 and IPv6 in a table of five differences.',
  ],
  'net_mac_arp': [
    'Find your MAC address and your gateway’s MAC address with arp -a.',
    'Capture an ARP request and reply in Wireshark and note the fields.',
    'Explain how ARP spoofing works and one defence, without testing it on any real network.',
  ],
  'net_routing_switching': [
    'Build two networks joined by a router in Packet Tracer and set the gateways.',
    'Look at a switch’s MAC table in the simulator and explain how it learned the entries.',
    'Add a static route and test it with ping.',
  ],
  'net_tcp_udp': [
    'Capture a TCP three-way handshake in Wireshark and label SYN, SYN-ACK and ACK.',
    'List five applications and say whether each uses TCP or UDP, and why.',
    'Run ss -tuln or netstat -an and name the services listening on your machine.',
  ],
  'net_dns': [
    'Use nslookup or dig to find the A, MX and NS records of a domain.',
    'Capture a DNS query and its response in Wireshark.',
    'Change your DNS server temporarily and compare lookup times.',
  ],
  'net_dhcp': [
    'Renew your lease and capture the Discover, Offer, Request and Ack messages.',
    'Configure DHCP on a router in Packet Tracer and check that clients receive addresses.',
    'Find your lease time and your DHCP server’s address.',
  ],
  'net_http_https': [
    'Open browser developer tools and inspect the request and response headers of a site.',
    'Use curl -I on an HTTP and an HTTPS address and compare the responses.',
    'List five HTTP status codes with their meaning and one example each.',
  ],
  'net_common_protocols': [
    'Make a table of ten protocols with port, layer and secure alternative.',
    'Connect to your own Linux VM with SSH and explain what is encrypted.',
    'Run ping and find the ICMP packets in Wireshark.',
  ],
  'net_configuration': [
    'Set a static IP on a Packet Tracer device and test connectivity.',
    'Document the IP, mask, gateway and DNS of three devices in a table.',
    'Create an IP address conflict in the simulator and fix it.',
  ],
  'net_troubleshooting': [
    'Break a Packet Tracer network with a wrong gateway and fix it using ping and traceroute.',
    'Write a troubleshooting checklist that goes from the physical layer upward.',
    'Diagnose a case where ping to an IP works but ping to a name fails.',
  ],
  'net_wireless_networking': [
    'Compare 2.4 GHz and 5 GHz on your own router and note the signal and speed.',
    'Check your Wi-Fi security mode and move to WPA2 or WPA3 if needed.',
    'Explain how an evil twin access point works and how users can avoid it.',
  ],
  'net_simulation_practice': [
    'Design a small office network with two subnets in Packet Tracer.',
    'Document the design with an addressing table and a diagram.',
    'Test every connection and write a short test report.',
  ],
  'pentest_intro': [
    'Explain the difference between a vulnerability scan, a penetration test and a red team exercise.',
    'Draft a one-page rules of engagement for a made-up lab test, with scope and exclusions.',
    'Create a free TryHackMe account and finish a beginner room.',
  ],
  'pentest_networking': [
    'Label ten common ports with their services.',
    'Map your lab network and list the services by port.',
    'Capture traffic between two lab machines in Wireshark and identify the protocols.',
  ],
  'pentest_linux_fundamentals': [
    'Complete the first ten levels of OverTheWire Bandit.',
    'Create a user and a file, change permissions with chmod and show before and after.',
    'Write a cheat sheet of 20 commands you used.',
  ],
  'pentest_windows_fundamentals': [
    'Explore Task Manager, the Registry Editor (read only) and Event Viewer in a Windows VM.',
    'Create a local user and group and set permissions on a folder.',
    'Complete a Windows fundamentals room on TryHackMe.',
  ],
  'pentest_web_technologies': [
    'Inspect a page with developer tools: HTML, cookies and network requests.',
    'Use curl to send GET and POST requests to a practice site.',
    'Run OWASP Juice Shop in your own lab and browse it.',
  ],
  'pentest_network_services': [
    'Start FTP and SSH services in your lab and see what a scan reveals.',
    'Compare FTP and SFTP traffic in Wireshark.',
    'List five risky services and how to secure each.',
  ],
  'pentest_databases': [
    'Create a small SQLite or MySQL database and practise SELECT, WHERE and JOIN.',
    'Complete the SQLBolt lessons.',
    'Explain SQL injection with a safe example and show the parameterized fix.',
  ],
  'pentest_information_gathering': [
    'Use whois and DNS lookups on a domain you own or have permission to test.',
    'Write a one-page passive reconnaissance report for a practice target.',
    'List what an attacker could learn about you from public profiles and tighten your privacy settings.',
  ],
  'pentest_network_scanning': [
    'Scan your own lab VM with nmap -sV and record the open ports and versions.',
    'Compare a quick scan with a full scan in time and results.',
    'Write the written-permission checklist you would need before scanning a real network.',
  ],
  'pentest_enumeration': [
    'Enumerate the services on a lab VM and list versions and possible weak points.',
    'Complete an enumeration room on TryHackMe.',
    'Record your notes in a template: host, port, service and finding.',
  ],
  'pentest_vulnerability_assessment': [
    'Look up three CVEs in the NVD and summarize the CVSS score and the fix for each.',
    'Run a vulnerability scanner against your own lab VM and mark any false positives.',
    'Rank five findings by risk and justify the order.',
  ],
  'pentest_methodology': [
    'Draw the penetration testing phases as a flowchart with one example action each.',
    'Compare PTES and the OWASP Web Security Testing Guide in a short table.',
    'Plan a test of a lab network: scope, steps, tools and deliverables.',
  ],
  'pentest_reporting_documentation': [
    'Write one full finding: title, severity, evidence, impact and fix.',
    'Write a half-page executive summary for non-technical readers.',
    'Read a public sample pentest report and list three ways to improve it.',
  ],
};
