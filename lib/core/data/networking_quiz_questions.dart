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
};
