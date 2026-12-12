class LearningResource {
  const LearningResource(this.title, this.type, this.url);

  final String title;
  final String type;
  final String url;
}

const _cisa = LearningResource(
  'CISA Best Practices',
  'Guide',
  'https://www.cisa.gov/topics/cybersecurity-best-practices',
);
const _nistCsf = LearningResource(
  'NIST Cybersecurity Framework',
  'Framework',
  'https://www.nist.gov/cyberframework',
);
const _glossary = LearningResource(
  'NIST Glossary',
  'Reference',
  'https://csrc.nist.gov/glossary',
);
const _identity = LearningResource(
  'NIST Digital Identity Guidelines',
  'Standard',
  'https://pages.nist.gov/800-63-4/',
);
const _cheats = LearningResource(
  'OWASP Cheat Sheets',
  'Reference',
  'https://cheatsheetseries.owasp.org/',
);
const _attack = LearningResource(
  'MITRE ATT&CK',
  'Reference',
  'https://attack.mitre.org/',
);
const _encryption = LearningResource(
  'What is encryption?',
  'Article',
  'https://www.cloudflare.com/learning/ssl/what-is-encryption/',
);
const _netacad = LearningResource(
  'Cisco Networking Academy',
  'Course',
  'https://www.netacad.com/',
);
const _packetTracer = LearningResource(
  'Cisco Packet Tracer',
  'Practice',
  'https://www.netacad.com/cisco-packet-tracer',
);
const _netBasics = LearningResource(
  'Cloudflare Learning Center',
  'Article',
  'https://www.cloudflare.com/learning/',
);
const _osi = LearningResource(
  'The OSI model',
  'Article',
  'https://www.cloudflare.com/learning/ddos/glossary/open-systems-interconnection-model-osi/',
);
const _tcpIp = LearningResource(
  'What is TCP/IP?',
  'Article',
  'https://www.cloudflare.com/learning/ddos/glossary/tcp-ip/',
);
const _ipv4 = LearningResource(
  'RFC 791: Internet Protocol',
  'Standard',
  'https://www.rfc-editor.org/rfc/rfc791',
);
const _subnet = LearningResource(
  'What is a subnet?',
  'Article',
  'https://www.cloudflare.com/learning/network-layer/what-is-a-subnet/',
);
const _ipv6 = LearningResource(
  'RFC 8200: IPv6',
  'Standard',
  'https://www.rfc-editor.org/rfc/rfc8200',
);
const _arp = LearningResource(
  'RFC 826: ARP',
  'Standard',
  'https://www.rfc-editor.org/rfc/rfc826',
);
const _routing = LearningResource(
  'What is routing?',
  'Article',
  'https://www.cloudflare.com/learning/network-layer/what-is-routing/',
);
const _udp = LearningResource(
  'What is UDP?',
  'Article',
  'https://www.cloudflare.com/learning/ddos/glossary/user-datagram-protocol-udp/',
);
const _dns = LearningResource(
  'What is DNS?',
  'Article',
  'https://www.cloudflare.com/learning/dns/what-is-dns/',
);
const _dhcp = LearningResource(
  'RFC 2131: DHCP',
  'Standard',
  'https://www.rfc-editor.org/rfc/rfc2131',
);
const _http = LearningResource(
  'MDN: HTTP',
  'Reference',
  'https://developer.mozilla.org/en-US/docs/Web/HTTP',
);
const _web = LearningResource(
  'MDN: Learn Web Development',
  'Course',
  'https://developer.mozilla.org/en-US/docs/Learn_web_development',
);
const _wireshark = LearningResource(
  'Wireshark Documentation',
  'Reference',
  'https://www.wireshark.org/docs/',
);
const _linux = LearningResource(
  'Linux Command Line for Beginners',
  'Tutorial',
  'https://ubuntu.com/tutorials/command-line-for-beginners',
);
const _bandit = LearningResource(
  'OverTheWire: Bandit',
  'Practice',
  'https://overthewire.org/wargames/bandit/',
);
const _windows = LearningResource(
  'Windows Server Documentation',
  'Reference',
  'https://learn.microsoft.com/en-us/windows-server/',
);
const _sql = LearningResource('SQLBolt', 'Practice', 'https://sqlbolt.com/');
const _nmap = LearningResource(
  'Nmap Reference Guide',
  'Reference',
  'https://nmap.org/book/man.html',
);
const _portswigger = LearningResource(
  'PortSwigger Web Security Academy',
  'Course',
  'https://portswigger.net/web-security',
);
const _nvd = LearningResource(
  'National Vulnerability Database',
  'Reference',
  'https://nvd.nist.gov/',
);
const _nist115 = LearningResource(
  'NIST SP 800-115: Security Testing',
  'Standard',
  'https://csrc.nist.gov/pubs/sp/800/115/final',
);
const _wstg = LearningResource(
  'OWASP Web Security Testing Guide',
  'Guide',
  'https://owasp.org/www-project-web-security-testing-guide/',
);
const _thm = LearningResource(
  'TryHackMe',
  'Practice',
  'https://tryhackme.com/',
);

const topicResources = <String, List<LearningResource>>{
  'what_is_cybersecurity': [_cisa, _glossary],
  'cia_triad': [_glossary, _nistCsf],
  'types_of_cybersecurity': [_nistCsf, _netBasics],
  'cybersecurity_threats': [_attack, _cisa],
  'authentication_authorization': [_identity, _cheats],
  'encryption_fundamentals': [_encryption, _cheats],
  'security_policies_risk': [_nistCsf, _glossary],
  'common_security_technologies': [_netBasics, _cisa],
  'password_security': [_identity, _cisa],
  'social_engineering_awareness': [_cisa, _attack],
  'personal_device_security': [_cisa, _glossary],
  'net_intro_computer_networks': [_netacad, _netBasics],
  'net_components': [_netacad, _packetTracer],
  'net_osi_model': [_osi, _netacad],
  'net_tcp_ip_model': [_tcpIp, _netacad],
  'net_ipv4_addressing': [_ipv4, _netacad],
  'net_subnetting': [_subnet, _packetTracer],
  'net_ipv6_fundamentals': [_ipv6, _netacad],
  'net_mac_arp': [_arp, _wireshark],
  'net_routing_switching': [_routing, _packetTracer],
  'net_tcp_udp': [_tcpIp, _udp],
  'net_dns': [_dns, _wireshark],
  'net_dhcp': [_dhcp, _packetTracer],
  'net_http_https': [_http, _encryption],
  'net_common_protocols': [_netBasics, _wireshark],
  'net_configuration': [_packetTracer, _netacad],
  'net_troubleshooting': [_wireshark, _packetTracer],
  'net_wireless_networking': [_netacad, _cisa],
  'net_simulation_practice': [_packetTracer, _netacad],
  'pentest_intro': [_nist115, _thm],
  'pentest_networking': [_tcpIp, _wireshark],
  'pentest_linux_fundamentals': [_linux, _bandit],
  'pentest_windows_fundamentals': [_windows, _thm],
  'pentest_web_technologies': [_web, _http],
  'pentest_network_services': [_nmap, _netBasics],
  'pentest_databases': [_sql, _cheats],
  'pentest_information_gathering': [_wstg, _attack],
  'pentest_network_scanning': [_nmap, _thm],
  'pentest_enumeration': [_nmap, _attack],
  'pentest_vulnerability_assessment': [_nvd, _portswigger],
  'pentest_methodology': [_nist115, _wstg],
  'pentest_reporting_documentation': [_nist115, _wstg],
  'soc_role_and_tiers': [_cisa, _nistCsf],
  'soc_logs_and_events': [_cisa, _glossary],
  'soc_network_monitoring_basics': [_wireshark, _netBasics],
  'soc_siem_fundamentals': [_cisa, _glossary],
  'soc_alert_triage': [_attack, _cisa],
  'soc_threat_intelligence': [_attack, _nvd],
  'soc_mitre_attack': [_attack, _wstg],
  'soc_incident_response': [_cisa, _nist115],
  'soc_phishing_investigation': [_cisa, _attack],
  'soc_reporting_escalation': [_nist115, _cisa],
  'web_http_and_sessions': [_http, _web],
  'web_app_architecture_auth': [_web, _cheats],
  'web_burp_proxy_basics': [_portswigger, _thm],
  'web_injection_sqli': [_portswigger, _sql],
  'web_xss': [_portswigger, _cheats],
  'web_broken_authentication': [_cheats, _identity],
  'web_access_control_idor': [_portswigger, _cheats],
  'web_csrf_ssrf': [_portswigger, _cheats],
  'web_secure_coding_practices': [_cheats, _wstg],
  'web_testing_and_reporting': [_wstg, _portswigger],
  'linux_filesystem_navigation': [_linux, _bandit],
  'linux_files_text_processing': [_linux, _bandit],
  'linux_users_permissions': [_linux, _bandit],
  'linux_processes_services': [_linux, _cisa],
  'linux_package_management': [_linux, _nistCsf],
  'linux_networking_commands': [_linux, _wireshark],
  'linux_logs_monitoring': [_linux, _cisa],
  'linux_ssh_and_firewall': [_linux, _cisa],
  'linux_bash_scripting': [_linux, _bandit],
  'linux_hardening_checklist': [_linux, _cisa],
};
