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
    'Review three phishing examples from a trusted awareness resource and annotate sender, urgency, link, and reporting cues.',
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
    'Map an isolated lab network you own or are authorized to test and list services by port.',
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
    'Start FTP and SSH services in an isolated lab and compare their exposure using an authorized scan.',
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
    'Scan only your own isolated lab VM with nmap -sV and record the open ports and versions.',
    'Compare a quick scan with a full scan in time and results.',
    'Write the written-permission checklist you would need before scanning a real network.',
  ],
  'pentest_enumeration': [
    'Enumerate services on your own isolated lab VM and record versions and follow-up questions.',
    'Complete an enumeration room on TryHackMe.',
    'Record your notes in a template: host, port, service and finding.',
  ],
  'pentest_vulnerability_assessment': [
    'Look up three CVEs in the NVD and summarize the CVSS score and the fix for each.',
    'Run a vulnerability scanner only against your own isolated lab VM and mark any false positives.',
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
  'soc_role_and_tiers': [
    'Draw a SOC tier model and assign three example responsibilities to each tier.',
    'Write a shift handoff for one simulated alert with owner, status and next step.',
    'Compare one L1 and one L2 investigation in a table of evidence and decisions.',
  ],
  'soc_logs_and_events': [
    'Create a small set of authentication events and correlate them by host and timestamp.',
    'List five fields you would expect in a Windows security event.',
    'Use journalctl on your own Linux system to find three authentication or service events.',
  ],
  'soc_network_monitoring_basics': [
    'Record active connections on your own system with ss and classify each destination.',
    'Capture one page load in Wireshark and summarize source, destination and protocol.',
    'Create a table of normal and suspicious signs in network flow data.',
  ],
  'soc_siem_fundamentals': [
    'Install or open a SIEM lab and ingest a sample authentication log.',
    'Write a query that finds failed logins by one host in sample data.',
    'Build a small dashboard showing alert count by severity.',
  ],
  'soc_alert_triage': [
    'Triage three sample alerts and record status, evidence and next action.',
    'Create a triage checklist covering owner, scope, severity and false positive checks.',
    'Compare a false positive and a confirmed incident using a two-column evidence table.',
  ],
  'soc_threat_intelligence': [
    'Look up one public indicator in a sandboxed intelligence platform and record its context.',
    'Create a small indicator table with IP, hash, source and confidence.',
    'Map three threat reports to ATT&CK techniques and note the shared evidence.',
  ],
  'soc_mitre_attack': [
    'Map five observed lab actions to ATT&CK tactics and techniques.',
    'Build a one-page ATT&CK heat map for a sample ransomware report.',
    'Identify one detection gap for a mapped technique and write a possible data source.',
  ],
  'soc_incident_response': [
    'Create a sample incident timeline with detection, containment and recovery times.',
    'Write a containment plan for a lab-host compromise without erasing evidence.',
    'Build an evidence checklist with source, collector, time and integrity notes.',
  ],
  'soc_phishing_investigation': [
    'Inspect a safe sample phishing message and record sender, links and header anomalies.',
    'Search one lab mail dataset for a sample sender or subject pattern.',
    'Write a response checklist for reported phishing that includes scope and containment.',
  ],
  'soc_reporting_escalation': [
    'Write an executive summary for a simulated phishing incident.',
    'Create an incident escalation matrix with severity, owner and response time.',
    'Record a finding with evidence, impact, timeline and recommended action.',
  ],
  'web_http_and_sessions': [
    'Open browser developer tools and inspect headers and cookies for a lab page.',
    'Send a GET and POST request to a local practice app with curl.',
    'Draw the request and response flow for a login session.',
  ],
  'web_app_architecture_auth': [
    'Draw the browser, application and database components for a local lab app.',
    'Trace one login request from form submission through server authentication.',
    'Compare cookie, bearer token and basic authentication in a table.',
  ],
  'web_burp_proxy_basics': [
    'Configure Burp Proxy with an authorized local practice app.',
    'Intercept one request, inspect its headers and send it back unchanged.',
    'Repeat a lab request in Repeater and document the response difference.',
  ],
  'web_injection_sqli': [
    'Complete an authorized SQL injection lab and identify the vulnerable parameter.',
    'Rewrite one unsafe query as a parameterized query in a local app.',
    'Use SQL injection payload knowledge to explain a finding without exploiting an external site.',
  ],
  'web_xss': [
    'Complete a reflected XSS room in OWASP Juice Shop or a local lab.',
    'Classify three sample inputs by HTML, attribute and JavaScript output context.',
    'Add context-sensitive encoding to a local practice page.',
  ],
  'web_broken_authentication': [
    'Test logout behavior in your own local practice app.',
    'Review password reset logic in a lab app and document token expiry and reuse.',
    'Inspect session cookie flags in an authorized local application.',
  ],
  'web_access_control_idor': [
    'Create two users in a local practice app and test object access between accounts.',
    'Write server-side authorization checks for object and role access.',
    'Map five app actions to required roles in an access-control table.',
  ],
  'web_csrf_ssrf': [
    'Build a local CSRF-safe form using a request token.',
    'Test an allowed and denied destination in a controlled SSRF lab.',
    'Compare the trust assumptions of CSRF and SSRF in a table.',
  ],
  'web_secure_coding_practices': [
    'Add server-side allowlist validation to one local form.',
    'Move one lab secret to environment configuration and verify source control is clean.',
    'Apply HTML and attribute encoding to one practice page.',
  ],
  'web_testing_and_reporting': [
    'Create a scoped test plan for OWASP Juice Shop running only on your own system.',
    'Write one web finding with URL, evidence, impact and remediation.',
    'Retest a fixed issue in a local app and record the before and after evidence.',
  ],
  'linux_filesystem_navigation': [
    'Create a lab folder tree and navigate it using cd, pwd, ls and find.',
    'Copy, move and remove temporary files in your own Linux lab.',
    'Create one absolute path and one relative path to the same file.',
  ],
  'linux_files_text_processing': [
    'Search a local log file with grep for one repeated event.',
    'Pipe ls output through sort and head in a lab session.',
    'Create a text file and compare cat, less and sed views.',
  ],
  'linux_users_permissions': [
    'Create a local lab user and group and assign a shared folder.',
    'Change a file from 640 to 750 with chmod and explain the resulting modes.',
    'Use chown on a lab file and verify ownership with ls -l.',
  ],
  'linux_processes_services': [
    'Start and stop a local practice service with systemctl.',
    'Inspect five processes with ps or top and record CPU and memory use.',
    'Write a short explanation of one process state you observe.',
  ],
  'linux_package_management': [
    'Search, install and remove a small practice package on your lab system.',
    'List enabled repositories and explain one package source.',
    'Check whether package updates are available and review pending changes.',
  ],
  'linux_networking_commands': [
    'Record interface addresses and routes with ip addr and ip route.',
    'Ping a lab gateway and a lab VM, then explain the result.',
    'Run ss -tuln and classify each listening service.',
  ],
  'linux_logs_monitoring': [
    'Filter journalctl entries for one local service.',
    'Use df and free to record disk and memory status on your lab host.',
    'Configure a small test log and rotate it using an existing rotation tool.',
  ],
  'linux_ssh_and_firewall': [
    'Generate an SSH key and connect to your own lab VM.',
    'Add a firewall rule that allows SSH only from your lab network.',
    'Review the SSH configuration and disable one unnecessary feature.',
  ],
  'linux_bash_scripting': [
    'Write a script that validates one argument and prints its usage.',
    'Create a loop that checks disk or service status for a list of targets.',
    'Run a script with set -e or set -u and fix one intentional error.',
  ],
  'linux_hardening_checklist': [
    'Apply five checklist items to a disposable Linux VM.',
    'Compare open services before and after hardening.',
    'Write a verification record for each applied hardening change.',
  ],
};
