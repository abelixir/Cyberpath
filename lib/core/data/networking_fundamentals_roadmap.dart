import 'cybersecurity_fundamentals_roadmap.dart';

const networkingFundamentalsRoadmap = CareerRoadmap(
  id: 'networking_fundamentals',
  title: 'Networking Fundamentals',
  description:
      'Build practical knowledge of network architecture, addressing, protocols, and administration.',
  stages: [
    RoadmapStage(
      id: 'networking_basics',
      title: 'Networking Basics',
      description:
          'Learn the purpose, components, and layered models of computer networks.',
      topics: [
        RoadmapTopic(
          id: 'net_intro_computer_networks',
          title: 'Intro to Computer Networks',
          description:
              'Explore how connected devices communicate and share resources.',
          difficulty: 'Beginner',
          objectives: [
            'Define a computer network',
            'Compare LANs, WANs, and other network scopes',
            'Describe common network topologies',
          ],
        ),
        RoadmapTopic(
          id: 'net_components',
          title: 'Network Components',
          description:
              'Identify the devices and media that make up modern networks.',
          difficulty: 'Beginner',
          objectives: [
            'Describe the roles of routers and switches',
            'Explain the purpose of access points and modems',
            'Compare wired and wireless transmission media',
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
            'Describe the function of each layer',
            'Relate common protocols and devices to OSI layers',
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
      title: 'Addressing and Communication',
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
            'Read dotted-decimal IPv4 addresses',
            'Distinguish network and host portions',
            'Recognize private, public, and special-purpose ranges',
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
            'Recognize IPv6 hexadecimal notation',
            'Apply IPv6 zero-compression rules',
            'Distinguish global, link-local, and loopback addresses',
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
            'Explain how ARP maps IPv4 addresses to MAC addresses',
            'Trace local traffic from address resolution to frame delivery',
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
      title: 'Network Protocols',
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
            'Explain ports and transport-layer communication',
            'Compare TCP reliability with UDP simplicity',
            'Identify suitable use cases for TCP and UDP',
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
            'Describe the hierarchical DNS namespace',
            'Explain recursive and authoritative resolution',
            'Recognize common DNS record types',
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
            'Describe the DHCP client-server process',
            'Identify common DHCP configuration options',
            'Recognize address lease and renewal behavior',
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
            'Identify the main parts of an HTTP request and response',
            'Recognize common HTTP methods and status codes',
            'Explain how HTTPS uses TLS to protect traffic',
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
      title: 'Network Administration',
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
            'Inspect IP address, gateway, and DNS settings',
            'Configure basic static and automatic addressing',
            'Verify local and remote connectivity',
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
            'Describe access points, SSIDs, and wireless channels',
            'Recognize common Wi-Fi generations and frequency bands',
            'Explain basic wireless security practices',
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
