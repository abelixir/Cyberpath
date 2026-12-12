import 'cybersecurity_fundamentals_roadmap.dart';

const linuxSysadminRoadmap = CareerRoadmap(
  id: 'linux_system_administration',
  title: 'Linux and System Administration',
  description:
      'Build Linux command-line, administration, networking, hardening, and automation skills.',
  stages: [
    RoadmapStage(
      id: 'linux_basics',
      title: 'Linux Basics',
      description:
          'Learn the Linux filesystem, text tools, users, and permission model.',
      topics: [
        RoadmapTopic(
          id: 'linux_filesystem_navigation',
          title: 'Filesystem Navigation',
          description:
              'Navigate directories and manage files with the Linux command line.',
          difficulty: 'Beginner',
          objectives: [
            'Use basic navigation commands',
            'Create, copy and move files',
            'Interpret absolute and relative paths',
          ],
        ),
        RoadmapTopic(
          id: 'linux_files_text_processing',
          title: 'Files and Text Processing',
          description:
              'Read files and process text using standard Linux command-line tools.',
          difficulty: 'Beginner',
          objectives: [
            'View and edit text files',
            'Search text with grep',
            'Combine commands with pipes',
          ],
          prerequisites: ['linux_filesystem_navigation'],
        ),
        RoadmapTopic(
          id: 'linux_users_permissions',
          title: 'Users and Permissions',
          description:
              'Manage users and groups and understand file ownership and modes.',
          difficulty: 'Beginner',
          objectives: [
            'Explain users and groups',
            'Read permission modes',
            'Use chmod and chown',
          ],
          prerequisites: ['linux_filesystem_navigation'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'linux_administration',
      title: 'Administration',
      description:
          'Administer processes, packages, network settings, and system logs.',
      topics: [
        RoadmapTopic(
          id: 'linux_processes_services',
          title: 'Processes and Services',
          description: 'Inspect processes and manage services with systemd.',
          difficulty: 'Intermediate',
          objectives: [
            'Inspect running processes',
            'Control systemd services',
            'Interpret process states',
          ],
          prerequisites: ['linux_users_permissions'],
        ),
        RoadmapTopic(
          id: 'linux_package_management',
          title: 'Package Management',
          description:
              'Install, update, and verify software using the platform package manager.',
          difficulty: 'Intermediate',
          objectives: [
            'Search for packages',
            'Install and remove software',
            'Explain package repositories',
          ],
          prerequisites: ['linux_filesystem_navigation'],
        ),
        RoadmapTopic(
          id: 'linux_networking_commands',
          title: 'Networking Commands',
          description:
              'Use Linux tools to inspect interfaces, routes, connections, and DNS.',
          difficulty: 'Intermediate',
          objectives: [
            'Show addresses and routes',
            'Test connectivity',
            'Inspect listening sockets',
          ],
          prerequisites: ['linux_filesystem_navigation'],
        ),
        RoadmapTopic(
          id: 'linux_logs_monitoring',
          title: 'Logs and Monitoring',
          description:
              'Read journal and service logs and monitor basic system health.',
          difficulty: 'Intermediate',
          objectives: [
            'Search systemd journal entries',
            'Inspect application logs',
            'Monitor disk and memory use',
          ],
          prerequisites: ['linux_processes_services'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'linux_hardening_automation',
      title: 'Hardening and Automation',
      description:
          'Secure remote access and firewalls and automate repeatable administration tasks.',
      topics: [
        RoadmapTopic(
          id: 'linux_ssh_and_firewall',
          title: 'SSH and Firewall',
          description:
              'Configure SSH and host firewall rules for controlled remote access.',
          difficulty: 'Intermediate',
          objectives: [
            'Configure key-based SSH',
            'Explain basic firewall rules',
            'Reduce exposed services',
          ],
          prerequisites: [
            'linux_networking_commands',
            'linux_users_permissions',
          ],
        ),
        RoadmapTopic(
          id: 'linux_bash_scripting',
          title: 'Bash Scripting',
          description:
              'Write and run Bash scripts that perform repeatable system tasks safely.',
          difficulty: 'Intermediate',
          objectives: [
            'Use variables and conditions',
            'Process arguments and loops',
            'Handle script errors',
          ],
          prerequisites: [
            'linux_files_text_processing',
            'linux_users_permissions',
          ],
        ),
        RoadmapTopic(
          id: 'linux_hardening_checklist',
          title: 'Linux Hardening Checklist',
          description:
              'Apply a practical baseline for accounts, updates, services, logging, and access.',
          difficulty: 'Intermediate',
          objectives: [
            'Create a hardening checklist',
            'Prioritize system changes',
            'Verify each applied control',
          ],
          prerequisites: ['linux_ssh_and_firewall', 'linux_logs_monitoring'],
        ),
      ],
    ),
  ],
);
