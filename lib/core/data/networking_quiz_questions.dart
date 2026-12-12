import 'quiz_questions.dart';

const networkingQuizQuestions = <String, List<QuizQuestion>>{
  'net_intro_computer_networks': [
    QuizQuestion(
      'What is a computer network?',
      [
        'Connected devices that share data and resources',
        'A single offline computer',
        'A programming language',
      ],
      'Networking is about communication between devices.',
    ),
    QuizQuestion(
      'A network covering one building is usually a:',
      ['LAN', 'WAN', 'CPU'],
      'LAN means Local Area Network.',
    ),
    QuizQuestion('The largest WAN is:', [
      'The internet',
      'A home printer',
      'A USB cable',
    ], 'It connects networks worldwide.'),
    QuizQuestion(
      'In the client-server model, the server:',
      [
        'Provides services to clients',
        'Only sends keyboard input',
        'Cannot store data',
      ],
      'Clients request and servers respond.',
    ),
  ],
  'net_components': [
    QuizQuestion(
      'Which device connects different networks?',
      ['Router', 'Monitor', 'Keyboard'],
      'Routers forward packets between networks.',
    ),
    QuizQuestion('A switch mainly connects:', [
      'Devices within the same LAN',
      'Two power supplies',
      'A screen to a mouse',
    ], 'It forwards frames using MAC addresses.'),
    QuizQuestion('A NIC is:', [
      'The hardware that connects a device to a network',
      'A web browser',
      'A type of malware',
    ], 'NIC means Network Interface Card.'),
    QuizQuestion('An access point provides:', [
      'Wireless access to a wired network',
      'Extra disk space',
      'Password cracking',
    ], 'It bridges Wi-Fi and Ethernet.'),
  ],
  'net_osi_model': [
    QuizQuestion('How many layers does the OSI model have?', [
      '7',
      '4',
      '5',
    ], 'From Physical to Application.'),
    QuizQuestion(
      'Routing happens at which layer?',
      ['Network', 'Physical', 'Session'],
      'Layer 3 handles IP addressing and routing.',
    ),
    QuizQuestion('TCP belongs to which layer?', [
      'Transport',
      'Data Link',
      'Presentation',
    ], 'Layer 4 manages end-to-end delivery.'),
    QuizQuestion('Cables and signals belong to:', [
      'Physical layer',
      'Application layer',
      'Network layer',
    ], 'Layer 1 moves raw bits.'),
  ],
  'net_tcp_ip_model': [
    QuizQuestion(
      'The common TCP/IP model has how many layers?',
      ['4', '7', '2'],
      'Link, Internet, Transport and Application.',
    ),
    QuizQuestion('IP works in which layer?', [
      'Internet',
      'Application',
      'Link',
    ], 'It addresses and routes packets.'),
    QuizQuestion('HTTP is part of the:', [
      'Application layer',
      'Link layer',
      'Internet layer',
    ], 'It is used directly by applications.'),
    QuizQuestion(
      'Adding headers as data moves down the layers is:',
      ['Encapsulation', 'Subnetting', 'Routing'],
      'Each layer wraps the data from above.',
    ),
  ],
  'net_ipv4_addressing': [
    QuizQuestion('How long is an IPv4 address?', [
      '32 bits',
      '64 bits',
      '128 bits',
    ], 'It is written as four octets.'),
    QuizQuestion(
      'Which is a private address?',
      ['192.168.1.10', '8.8.8.8', '1.1.1.1'],
      '192.168.0.0/16 is reserved for private use.',
    ),
    QuizQuestion('127.0.0.1 is the:', [
      'Loopback address',
      'Broadcast address',
      'Default gateway',
    ], 'It refers to the device itself.'),
    QuizQuestion('Which is a valid IPv4 address?', [
      '10.0.0.5',
      '256.1.1.1',
      '10.0.0',
    ], 'Four numbers, each from 0 to 255.'),
  ],
  'net_subnetting': [
    QuizQuestion('The mask for /24 is:', [
      '255.255.255.0',
      '255.255.0.0',
      '255.0.0.0',
    ], '24 bits are set to one.'),
    QuizQuestion(
      'Usable hosts in a /24 network:',
      ['254', '256', '128'],
      'Network and broadcast addresses are excluded.',
    ),
    QuizQuestion('Usable hosts in a /26 network:', [
      '62',
      '64',
      '30',
    ], '6 host bits give 64 addresses, minus 2.'),
    QuizQuestion('Subnetting is used to:', [
      'Divide a network into smaller networks',
      'Encrypt files',
      'Increase cable length',
    ], 'It improves organization and control.'),
  ],
  'net_ipv6_fundamentals': [
    QuizQuestion('How long is an IPv6 address?', [
      '128 bits',
      '32 bits',
      '48 bits',
    ], 'It provides a far larger address space.'),
    QuizQuestion('IPv6 addresses are written in:', [
      'Hexadecimal',
      'Decimal only',
      'Binary words',
    ], 'Groups are separated by colons.'),
    QuizQuestion('The IPv6 loopback address is:', [
      '::1',
      '127::',
      'fe80::',
    ], 'It refers to the device itself.'),
    QuizQuestion('Link-local addresses start with:', [
      'fe80',
      '2001',
      'ff00',
    ], 'They work only on the local link.'),
  ],
  'net_mac_arp': [
    QuizQuestion('How long is a typical MAC address?', [
      '48 bits',
      '32 bits',
      '128 bits',
    ], 'It identifies a network interface.'),
    QuizQuestion('ARP finds:', [
      'The MAC address for an IPv4 address',
      'The domain for a website',
      'The fastest route',
    ], 'It is used on the local network.'),
    QuizQuestion('An ARP request is sent as:', [
      'A broadcast',
      'An email',
      'A DNS query',
    ], 'All local devices receive it.'),
    QuizQuestion('Fake ARP replies are used in:', [
      'ARP spoofing',
      'Subnetting',
      'Patching',
    ], 'ARP has no built-in authentication.'),
  ],
  'net_routing_switching': [
    QuizQuestion('A router chooses a path using its:', [
      'Routing table',
      'Browser history',
      'Password list',
    ], 'It matches the destination network.'),
    QuizQuestion(
      'A switch learns which addresses on each port?',
      ['MAC addresses', 'Domain names', 'Email addresses'],
      'It builds a MAC address table.',
    ),
    QuizQuestion('The default gateway is used to reach:', [
      'Other networks',
      'Only the local device',
      'The keyboard',
    ], 'Non-local traffic goes to it.'),
    QuizQuestion('VLANs are used to:', [
      'Separate a switch into logical networks',
      'Compress files',
      'Charge devices',
    ], 'They isolate broadcast domains.'),
  ],
  'net_tcp_udp': [
    QuizQuestion(
      'Which protocol guarantees ordered, reliable delivery?',
      ['TCP', 'UDP', 'ARP'],
      'TCP uses acknowledgements and retransmission.',
    ),
    QuizQuestion(
      'Which is better for live video calls?',
      ['UDP', 'TCP', 'None'],
      'UDP has lower delay and tolerates some loss.',
    ),
    QuizQuestion('The TCP handshake has how many steps?', [
      '3',
      '2',
      '5',
    ], 'SYN, SYN-ACK, ACK.'),
    QuizQuestion('A port number identifies:', [
      'An application or service on a device',
      'A device’s MAC address',
      'A cable',
    ], 'Ports let one device run many services.'),
  ],
  'net_dns': [
    QuizQuestion('DNS translates:', [
      'Domain names into IP addresses',
      'IP addresses into MAC addresses',
      'Passwords into hashes',
    ], 'It lets people use names instead of numbers.'),
    QuizQuestion('Which record maps a name to an IPv4 address?', [
      'A',
      'MX',
      'TXT',
    ], 'AAAA is used for IPv6.'),
    QuizQuestion('An MX record is used for:', [
      'Mail servers',
      'Web pages',
      'Printers',
    ], 'It tells where to deliver email.'),
    QuizQuestion(
      'Faking DNS answers to redirect users is:',
      ['DNS spoofing', 'Subnetting', 'Routing'],
      'It can send victims to malicious sites.',
    ),
  ],
  'net_dhcp': [
    QuizQuestion('DHCP automatically provides:', [
      'IP address settings',
      'Website content',
      'Antivirus updates',
    ], 'It gives address, mask, gateway and DNS.'),
    QuizQuestion('The first DHCP message is:', [
      'Discover',
      'Offer',
      'Release',
    ], 'The client broadcasts it to find a server.'),
    QuizQuestion('A DHCP lease is:', [
      'The time an address is assigned',
      'A cable type',
      'A password',
    ], 'The client must renew it.'),
    QuizQuestion('A rogue DHCP server can:', [
      'Give clients wrong network settings',
      'Encrypt traffic',
      'Speed up Wi-Fi',
    ], 'It can redirect traffic through an attacker.'),
  ],
  'net_http_https': [
    QuizQuestion('HTTPS adds what to HTTP?', [
      'TLS encryption',
      'More speed',
      'DNS',
    ], 'It protects data in transit.'),
    QuizQuestion('HTTP status 404 means:', [
      'Not found',
      'Server error',
      'Success',
    ], '4xx codes are client errors.'),
    QuizQuestion(
      'Which method is normally used to submit form data?',
      ['POST', 'GET', 'TRACE'],
      'POST sends data in the request body.',
    ),
    QuizQuestion('The default HTTPS port is:', [
      '443',
      '80',
      '22',
    ], 'HTTP uses 80.'),
  ],
  'net_common_protocols': [
    QuizQuestion(
      'Which protocol gives secure remote command-line access?',
      ['SSH', 'Telnet', 'HTTP'],
      'SSH encrypts the session; Telnet does not.',
    ),
    QuizQuestion('SMTP is used for:', [
      'Sending email',
      'Browsing websites',
      'Assigning IPs',
    ], 'It moves mail between servers.'),
    QuizQuestion('SFTP differs from FTP because it:', [
      'Encrypts transfers',
      'Is faster',
      'Needs no login',
    ], 'It runs over SSH.'),
    QuizQuestion('ICMP is mostly used for:', [
      'Network diagnostics such as ping',
      'Email',
      'File sharing',
    ], 'It reports errors and tests reachability.'),
  ],
  'net_configuration': [
    QuizQuestion('Which command shows IP settings on Windows?', [
      'ipconfig',
      'ls',
      'chmod',
    ], 'Linux uses ip addr.'),
    QuizQuestion('A static IP address is:', [
      'Manually set and fixed',
      'Assigned randomly each time',
      'Always private',
    ], 'Servers often use static addresses.'),
    QuizQuestion('The default gateway is:', [
      'The router used to reach other networks',
      'The DNS server',
      'The switch port',
    ], 'Traffic to other networks goes through it.'),
    QuizQuestion(
      'Two devices have the same IP on a LAN. This causes:',
      ['An address conflict', 'Faster speed', 'Better security'],
      'Addresses must be unique on a network.',
    ),
  ],
  'net_troubleshooting': [
    QuizQuestion('Which tool tests basic reachability?', [
      'ping',
      'nano',
      'zip',
    ], 'It sends ICMP echo requests.'),
    QuizQuestion('traceroute shows:', [
      'The hops a packet takes',
      'Saved passwords',
      'Disk usage',
    ], 'It helps locate where a path fails.'),
    QuizQuestion(
      'Ping works by IP but not by name. Likely problem?',
      ['DNS', 'Cable', 'Monitor'],
      'IP connectivity works; name resolution fails.',
    ),
    QuizQuestion(
      'A good first troubleshooting step is:',
      [
        'Check physical connections and link status',
        'Reinstall the OS',
        'Change all passwords',
      ],
      'Start with the simplest, lowest layer.',
    ),
  ],
  'net_wireless_networking': [
    QuizQuestion('The SSID is:', [
      'The wireless network name',
      'The password',
      'The MAC address',
    ], 'It identifies the network.'),
    QuizQuestion('Which Wi-Fi security is strongest?', [
      'WPA3',
      'WEP',
      'Open network',
    ], 'WEP is broken and easy to crack.'),
    QuizQuestion(
      'Which band usually has longer range?',
      ['2.4 GHz', '5 GHz', 'Both are identical'],
      '5 GHz is faster but covers less distance.',
    ),
    QuizQuestion(
      'An attacker’s access point copying a real network name is:',
      ['An evil twin', 'A switch', 'A VLAN'],
      'Users may connect to it by mistake.',
    ),
  ],
  'net_simulation_practice': [
    QuizQuestion('Why practice in a simulator?', [
      'Safe way to test configurations',
      'It replaces learning theory',
      'It needs no planning',
    ], 'Mistakes cost nothing in a lab.'),
    QuizQuestion('Which tool is a network simulator?', [
      'Cisco Packet Tracer',
      'Microsoft Paint',
      'A PDF reader',
    ], 'It models devices and links.'),
    QuizQuestion('Before configuring a lab, you should:', [
      'Plan addresses and topology',
      'Skip documentation',
      'Use random IPs',
    ], 'A plan prevents conflicts.'),
    QuizQuestion(
      'After changing a configuration, you should:',
      ['Test connectivity', 'Assume it works', 'Delete the lab'],
      'Verify with ping or traceroute.',
    ),
  ],
};
