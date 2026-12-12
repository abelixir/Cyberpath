import 'quiz_questions.dart';

const linuxSysadminQuizQuestions = <String, List<QuizQuestion>>{
  'linux_filesystem_navigation': [
    QuizQuestion('The Linux root directory is:', [
      '/',
      'C:\\',
      '~',
    ], 'The slash represents the filesystem root.'),
    QuizQuestion('Which command changes directory?', [
      'cd',
      'ls',
      'pwd',
    ], 'cd changes the working directory.'),
    QuizQuestion('The pwd command shows:', [
      'The current directory',
      'Installed packages',
      'Running processes',
    ], 'pwd prints the current working directory.'),
    QuizQuestion('An absolute path starts at:', [
      'The root directory',
      'The home folder only',
      'The last command',
    ], 'Absolute paths begin from /.'),
  ],
  'linux_files_text_processing': [
    QuizQuestion('grep is used to:', [
      'Search text patterns',
      'Change a user password',
      'Configure a route',
    ], 'grep filters lines matching patterns.'),
    QuizQuestion('The pipe symbol sends:', [
      'One command’s output to another',
      'A log file to an editor',
      'A process to the background',
    ], 'Pipes connect command input and output.'),
    QuizQuestion('cat is commonly used to:', [
      'Print file content',
      'Inspect a network route',
      'Stop a running process',
    ], 'cat concatenates and prints file content.'),
    QuizQuestion('sort arranges:', [
      'Input lines into order',
      'System configuration files',
      'Package dependency lists',
    ], 'sort can order lines by text or a key.'),
  ],
  'linux_users_permissions': [
    QuizQuestion('chmod changes:', [
      'File or directory permissions',
      'The Linux kernel version',
      'System package records',
    ], 'chmod modifies mode bits.'),
    QuizQuestion(
      'The rwx permissions represent:',
      [
        'Read, write and execute',
        'Owner, group and other',
        'Route, wait and exit',
      ],
      'The letters identify basic permission types.',
    ),
    QuizQuestion('chown changes:', [
      'File ownership',
      'File system labels',
      'Network interface names',
    ], 'chown changes owner or group.'),
    QuizQuestion('A group allows:', [
      'Shared access for multiple users',
      'Only the file owner',
      'A removed directory to return',
    ], 'Groups assign common permissions to members.'),
  ],
  'linux_processes_services': [
    QuizQuestion('ps shows:', [
      'Running process information',
      'Network DNS records',
      'Filesystem mount points',
    ], 'ps reports process state and details.'),
    QuizQuestion('systemctl manages:', [
      'systemd services',
      'Package unit files',
      'User login sessions',
    ], 'systemctl controls systemd units.'),
    QuizQuestion(
      'The top command shows:',
      [
        'Live process activity',
        'Static IP configuration',
        'Package repository names',
      ],
      'top displays changing process and resource data.',
    ),
    QuizQuestion('A zombie process is:', [
      'Terminated but not reaped',
      'Running in the background',
      'A kernel process only',
    ], 'Its entry remains until the parent reaps it.'),
  ],
  'linux_package_management': [
    QuizQuestion(
      'A package manager installs:',
      [
        'Software and dependencies',
        'A Linux kernel image',
        'A network configuration only',
      ],
      'Package managers resolve and install packages.',
    ),
    QuizQuestion(
      'apt is commonly used on:',
      ['Debian-based distributions', 'Network appliances', 'Web browsers'],
      'apt manages packages on Debian and related systems.',
    ),
    QuizQuestion(
      'Package repositories provide:',
      [
        'Approved software packages',
        'Software dependency metadata',
        'User account databases',
      ],
      'Repositories distribute and track package files.',
    ),
    QuizQuestion(
      'Before upgrading packages, you should:',
      [
        'Review pending changes and maintenance needs',
        'Stop all running services before every update',
        'Disable security monitoring before applying updates',
      ],
      'Updates can affect running systems and require planning.',
    ),
  ],
  'linux_networking_commands': [
    QuizQuestion('ip addr shows:', [
      'Network interface addresses',
      'Package configuration files',
      'User shell preferences',
    ], 'ip addr reports interface address state.'),
    QuizQuestion('ping tests:', [
      'Basic IP reachability',
      'A file’s file type',
      'A database connection',
    ], 'ping sends ICMP echo requests.'),
    QuizQuestion('ss displays:', [
      'Socket and listening-port information',
      'Network route tables for each interface',
      'Package release metadata from repositories',
    ], 'ss inspects network sockets.'),
    QuizQuestion(
      'A route table determines:',
      [
        'Where network traffic is sent',
        'Where shell variables are saved',
        'Which processes are running',
      ],
      'Routes select next hops for destination networks.',
    ),
  ],
  'linux_logs_monitoring': [
    QuizQuestion('journalctl reads:', [
      'systemd journal logs',
      'Binary package metadata',
      'Network route tables',
    ], 'journalctl queries journal records.'),
    QuizQuestion('disk free space is shown by:', [
      'df',
      'du',
      'mount',
    ], 'df reports filesystem capacity and use.'),
    QuizQuestion(
      'Memory use can be inspected with:',
      ['free', 'vmstat', 'top'],
      'free summarizes memory usage and availability.',
    ),
    QuizQuestion('Log rotation prevents:', [
      'Log files from growing without limit',
      'CPU load increases during log collection',
      'Package cache removal during system updates',
    ], 'Rotation archives and limits log size.'),
  ],
  'linux_ssh_and_firewall': [
    QuizQuestion('SSH provides:', [
      'Encrypted remote command-line access',
      'A file transfer protocol',
      'A package archive format',
    ], 'SSH encrypts remote login traffic.'),
    QuizQuestion(
      'Key-based SSH authentication uses:',
      [
        'A public and private key pair',
        'Only a password manager',
        'A shared account password',
      ],
      'The server holds the public key and the user holds the private key.',
    ),
    QuizQuestion('A firewall filters:', [
      'Network traffic using rules',
      'User application ports',
      'Kernel package versions',
    ], 'Firewall rules allow or deny traffic.'),
    QuizQuestion('The SSH private key should:', [
      'Be protected from unauthorized access',
      'Be shared publicly',
      'Be copied to public paste sites',
    ], 'A private key grants account access.'),
  ],
  'linux_bash_scripting': [
    QuizQuestion(
      'A Bash variable is assigned with:',
      ['NAME=value', 'NAME == value', 'set-name value'],
      'Assignment uses no spaces around the equals sign.',
    ),
    QuizQuestion('An if statement is used for:', [
      'Conditional execution',
      'Log file filtering',
      'DNS configuration',
    ], 'if chooses commands based on conditions.'),
    QuizQuestion('A loop repeats:', [
      'Commands over items or a count',
      'A firewall update for each configured rule',
      'A disk backup for each selected target',
    ], 'Loops automate repeated operations.'),
    QuizQuestion(
      'A script should handle:',
      [
        'Errors and invalid inputs',
        'All external input as trusted',
        'Every secret as reusable',
      ],
      'Safe scripts validate inputs and failure states.',
    ),
  ],
  'linux_hardening_checklist': [
    QuizQuestion(
      'System hardening means:',
      [
        'Reducing unnecessary exposure and risk',
        'Adding every available package',
        'Giving every user root',
      ],
      'Hardening applies safer baselines and removes unnecessary access.',
    ),
    QuizQuestion('Security updates should be:', [
      'Applied through a controlled process',
      'Ignored indefinitely',
      'Downloaded only once a year',
    ], 'Timely patching reduces known risk.'),
    QuizQuestion('Unused services should:', [
      'Be disabled or removed',
      'Be given public access',
      'Always remain running',
    ], 'Fewer services reduce the attack surface.'),
    QuizQuestion(
      'A hardening change should be:',
      [
        'Documented and verified',
        'Kept secret without records',
        'Applied without testing',
      ],
      'Verification and records support reliable administration.',
    ),
  ],
};
