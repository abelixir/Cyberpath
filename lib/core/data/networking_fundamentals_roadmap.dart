import 'cybersecurity_fundamentals_roadmap.dart';

const networkingFundamentalsRoadmap = CareerRoadmap(
  id: 'networking_fundamentals',
  title: 'Networking Fundamentals',
  description:
      'Build practical knowledge of network architecture, addressing, protocols, and administration.',
  stages: [
    RoadmapStage(
      id: 'networking_basics',
      title: 'Network Foundations and Models',
      description:
          'Identify network scope and components, then use layered models to describe communication.',
      topics: [
        RoadmapTopic(
          id: 'net_intro_computer_networks',
          title: 'Intro to Computer Networks',
          description:
              'Explore how connected devices communicate and share resources.',
          difficulty: 'Beginner',
          objectives: [
            'Define a computer network and identify the devices exchanging data in a scenario',
            'Classify example networks by scope, including LAN and WAN',
            'Draw a simple star or mesh topology and label its links',
          ],
        ),
        RoadmapTopic(
          id: 'net_components',
          title: 'Network Components',
          description:
              'Identify the devices and media that make up modern networks.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish router, switch, access point, modem, and NIC roles',
            'Select the component needed to connect two LANs or add Wi-Fi access',
            'Compare wired and wireless media for reliability, mobility, and interference',
          ],
          prerequisites: ['net_intro_computer_networks'],
        ),
        RoadmapTopic(
          id: 'net_osi_model',
          title: 'OSI Model',
          description:
              'Understand the seven-layer reference model and its use in troubleshooting.',
          difficulty: 'Beginner',
          objectives: [
            'Name the seven OSI layers in order',
            'Match a protocol or network device to its primary OSI layer',
            'Use the layers to describe where a given connectivity fault may occur',
          ],
          prerequisites: ['net_intro_computer_networks'],
        ),
        RoadmapTopic(
          id: 'net_tcp_ip_model',
          title: 'TCP/IP Model',
          description:
              'Learn how the TCP/IP model organizes protocols used across the internet.',
          difficulty: 'Beginner',
          objectives: [
            'Name the TCP/IP model layers',
            'Map TCP/IP layers to the OSI model',
            'Identify example protocols at each layer',
          ],
          prerequisites: ['net_osi_model'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'network_addressing_communication',
      title: 'Addressing and Packet Delivery',
      description:
          'Learn how devices are identified and how traffic moves between networks.',
      topics: [
        RoadmapTopic(
          id: 'net_ipv4_addressing',
          title: 'IPv4 Addressing',
          description:
              'Understand IPv4 address structure, address ranges, and network masks.',
          difficulty: 'Beginner',
          objectives: [
            'Parse a dotted-decimal IPv4 address and its CIDR prefix',
            'Identify network and host portions for a supplied prefix',
            'Classify sample addresses as private, public, loopback, or link-local',
          ],
          prerequisites: ['net_tcp_ip_model'],
        ),
        RoadmapTopic(
          id: 'net_subnetting',
          title: 'Subnetting',
          description:
              'Divide IPv4 networks into appropriately sized subnetworks.',
          difficulty: 'Intermediate',
          objectives: [
            'Interpret CIDR prefixes and subnet masks',
            'Calculate network and broadcast addresses',
            'Determine usable host ranges for a subnet',
            'Choose a subnet size for a basic requirement',
          ],
          prerequisites: ['net_ipv4_addressing'],
        ),
        RoadmapTopic(
          id: 'net_ipv6_fundamentals',
          title: 'IPv6 Fundamentals',
          description:
              'Explore IPv6 address notation, address types, and transition concepts.',
          difficulty: 'Beginner',
          objectives: [
            'Expand and compress an IPv6 address using the notation rules',
            'Classify global unicast, link-local, and loopback examples',
            'Explain one operational benefit of IPv6 address space',
          ],
          prerequisites: ['net_ipv4_addressing'],
        ),
        RoadmapTopic(
          id: 'net_mac_arp',
          title: 'MAC Addressing and ARP',
          description:
              'Learn how link-layer addresses and ARP support local network delivery.',
          difficulty: 'Beginner',
          objectives: [
            'Describe the structure of a MAC address',
            'Use an ARP table entry to relate a local IPv4 address to a MAC address',
            'Trace address resolution and frame delivery for a local destination',
            'Explain why a remote destination is resolved through the default gateway',
          ],
          prerequisites: ['net_components', 'net_ipv4_addressing'],
        ),
        RoadmapTopic(
          id: 'net_routing_switching',
          title: 'Routing and Switching',
          description:
              'Understand how switches forward frames and routers move packets between networks.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain how a switch learns MAC addresses',
            'Describe how routers select a next hop',
            'Compare switching and routing decisions',
            'Read a basic routing table',
          ],
          prerequisites: ['net_subnetting', 'net_mac_arp'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'network_protocols',
      title: 'Transport and Application Protocols',
      description:
          'Study transport, naming, configuration, and application protocols.',
      topics: [
        RoadmapTopic(
          id: 'net_tcp_udp',
          title: 'TCP and UDP',
          description:
              'Compare the two main transport protocols and their common use cases.',
          difficulty: 'Beginner',
          objectives: [
            'Explain how ports identify application endpoints on a host',
            'Compare TCP delivery guarantees with UDP behavior',
            'Choose TCP or UDP for a stated application requirement and justify the choice',
          ],
          prerequisites: ['net_tcp_ip_model'],
        ),
        RoadmapTopic(
          id: 'net_dns',
          title: 'DNS',
          description:
              'Learn how the Domain Name System resolves names to network records.',
          difficulty: 'Beginner',
          objectives: [
            'Trace a name lookup through a recursive resolver to an authoritative answer',
            'Distinguish recursive and authoritative DNS server roles',
            'Identify the purpose of A, AAAA, CNAME, and MX records',
          ],
          prerequisites: ['net_tcp_udp'],
        ),
        RoadmapTopic(
          id: 'net_dhcp',
          title: 'DHCP',
          description:
              'Understand how hosts automatically receive network configuration.',
          difficulty: 'Beginner',
          objectives: [
            'Order the DHCP Discover, Offer, Request, and Acknowledge exchange',
            'Identify address, subnet mask, gateway, and DNS in a lease',
            'Explain lease renewal and one consequence of a misconfigured DHCP server',
          ],
          prerequisites: ['net_ipv4_addressing', 'net_tcp_udp'],
        ),
        RoadmapTopic(
          id: 'net_http_https',
          title: 'HTTP and HTTPS',
          description:
              'Explore web request and response behavior and the role of TLS.',
          difficulty: 'Beginner',
          objectives: [
            'Identify method, path, headers, body, and status in a sample exchange',
            'Select an appropriate HTTP method and interpret a status code for a scenario',
            'Explain how TLS protects HTTPS traffic and what it does not guarantee',
          ],
          prerequisites: ['net_tcp_udp', 'net_dns'],
        ),
        RoadmapTopic(
          id: 'net_common_protocols',
          title: 'Common Network Protocols',
          description:
              'Recognize widely used protocols and the services they provide.',
          difficulty: 'Beginner',
          objectives: [
            'Identify common email and file-transfer protocols',
            'Recognize secure remote-administration protocols',
            'Relate common protocols to their typical ports',
            'Explain why secure protocol alternatives are preferred',
          ],
          prerequisites: ['net_tcp_udp'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'network_administration',
      title: 'Network Configuration and Troubleshooting',
      description:
          'Practice configuring, troubleshooting, and simulating network environments.',
      topics: [
        RoadmapTopic(
          id: 'net_configuration',
          title: 'Network Configuration',
          description:
              'Configure common host network settings and verify connectivity.',
          difficulty: 'Beginner',
          objectives: [
            'Inspect address, prefix, gateway, and DNS settings on a host',
            'Configure static or DHCP addressing in a simulator',
            'Verify local and remote connectivity and record the results',
          ],
          prerequisites: ['net_dhcp', 'net_dns'],
        ),
        RoadmapTopic(
          id: 'net_troubleshooting',
          title: 'Network Troubleshooting',
          description:
              'Use a structured process and common tools to diagnose connectivity issues.',
          difficulty: 'Intermediate',
          objectives: [
            'Follow a layered network troubleshooting process',
            'Use ping and traceroute to investigate connectivity',
            'Inspect name resolution and interface configuration',
            'Document findings and verify a resolution',
          ],
          prerequisites: ['net_configuration', 'net_routing_switching'],
        ),
        RoadmapTopic(
          id: 'net_wireless_networking',
          title: 'Wireless Networking',
          description:
              'Learn wireless network components, standards, and secure configuration.',
          difficulty: 'Beginner',
          objectives: [
            'Identify an access point, SSID, channel, and frequency band in a WLAN setup',
            'Compare 2.4 GHz and 5 GHz coverage and capacity tradeoffs',
            'Choose WPA2/WPA3 and a strong credential for a home WLAN scenario',
          ],
          prerequisites: ['net_components'],
        ),
        RoadmapTopic(
          id: 'net_simulation_practice',
          title: 'Network Simulation and Practice',
          description:
              'Apply networking concepts in a safe virtual lab environment.',
          difficulty: 'Intermediate',
          objectives: [
            'Build a small simulated network topology',
            'Configure addressing and basic routing',
            'Test connectivity and diagnose a simple fault',
            'Record the topology and configuration choices',
          ],
          prerequisites: ['net_troubleshooting', 'net_wireless_networking'],
        ),
      ],
    ),
  ],
);
