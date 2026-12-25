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
            'Use pwd, ls, and cd to locate and navigate a directory tree',
            'Create, copy, move, and remove files in a practice directory',
            'Resolve the same file using both absolute and relative paths',
            'Use find with a name or type filter to locate a practice file',
          ],
        ),
        RoadmapTopic(
          id: 'linux_files_text_processing',
          title: 'Files and Text Processing',
          description:
              'Read files and process text using standard Linux command-line tools.',
          difficulty: 'Beginner',
          objectives: [
            'Choose cat, less, or a text editor to inspect a file of an appropriate size',
            'Filter a sample log for a timestamp or event using grep',
            'Use a pipe to sort or count filtered output',
            'Redirect command output to a file without overwriting unrelated data',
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
            'Explain how users, groups, and ownership affect file access',
            'Translate a symbolic and numeric permission mode into read, write, and execute rights',
            'Apply chmod and chown to a practice file and verify the resulting ownership and mode',
            'Select permissions that grant only the access a stated task requires',
          ],
          prerequisites: ['linux_filesystem_navigation'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'linux_administration',
      title: 'Linux Administration and Operations',
      description:
          'Administer processes, packages, network settings, and system logs.',
      topics: [
        RoadmapTopic(
          id: 'linux_processes_services',
          title: 'Processes and Services',
          description: 'Inspect processes and manage services with systemd.',
          difficulty: 'Intermediate',
          objectives: [
            'Find a process by name and inspect its owner and resource use',
            'Check a systemd service status and review its recent journal entries',
            'Start or stop a practice service and verify the resulting state',
            'Distinguish a process from the service that manages it',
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
            'Search configured repositories for a named package',
            'Review package changes before installing or removing software in a lab',
            'Explain how a package repository supplies software and updates',
            'Check for available security updates using the platform package manager',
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
            'Display interface addresses and routes using standard Linux tools',
            'Test local and remote connectivity and record what each result establishes',
            'Inspect listening sockets and map one to its owning process',
            'Compare a successful IP connection with a failed DNS lookup',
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
            'Filter journalctl output by service and time range',
            'Locate a relevant entry in a local application log',
            'Use df and free to identify disk or memory pressure',
            'Summarize a warning with its timestamp, source, and likely operational impact',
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
            'Generate a key pair and configure key-based SSH access to a lab VM',
            'Explain how a firewall rule limits source, destination, protocol, and port',
            'Restrict an SSH rule to a lab source and verify access before ending the session',
            'Identify and disable an unnecessary service in a disposable system',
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
            'Write a script that uses variables and a condition to validate input',
            'Process a command-line argument and iterate over a short list',
            'Check command exit status and return a useful error message',
            'Run ShellCheck and correct at least one reported issue in a practice script',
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
            'Create a baseline checklist for accounts, updates, services, and logging',
            'Prioritize a proposed change by risk reduction and operational impact',
            'Apply selected controls to a disposable Linux VM',
            'Verify each change and record evidence of the resulting configuration',
          ],
          prerequisites: ['linux_ssh_and_firewall', 'linux_logs_monitoring'],
        ),
      ],
    ),
  ],
);
