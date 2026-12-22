import 'package:flutter/material.dart';

class CareerPathOption {
  const CareerPathOption({
    required this.name,
    required this.description,
    required this.icon,
  });

  final String name;
  final String description;
  final IconData icon;
}

const careerPathOptions = <CareerPathOption>[
  CareerPathOption(
    name: 'Cybersecurity Fundamentals',
    description:
        'Perfect for complete beginners. Learn core security concepts, threats, and basic defensive practices.',
    icon: Icons.shield_outlined,
  ),
  CareerPathOption(
    name: 'Networking Fundamentals',
    description:
        'Understand networks, protocols, and the foundations of secure communication.',
    icon: Icons.hub_outlined,
  ),
  CareerPathOption(
    name: 'Penetration Testing',
    description:
        'Learn ethical testing methods for identifying and validating security weaknesses.',
    icon: Icons.bug_report_outlined,
  ),
  CareerPathOption(
    name: 'SOC Analyst / Blue Team',
    description:
        'Build defensive skills for monitoring, investigating, and responding to security incidents.',
    icon: Icons.radar_outlined,
  ),
  CareerPathOption(
    name: 'Web Application Security',
    description:
        'Explore common web risks and learn how to assess and protect web applications.',
    icon: Icons.language_outlined,
  ),
  CareerPathOption(
    name: 'Linux and System Administration',
    description:
        'Develop Linux command-line and system management skills used in cybersecurity work.',
    icon: Icons.terminal_outlined,
  ),
];
