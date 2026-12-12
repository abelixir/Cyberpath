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
      'Mount a disk',
    ], 'grep filters lines matching patterns.'),
    QuizQuestion('The pipe symbol sends:', [
      'One command’s output to another',
      'A file to the recycle bin',
      'A process to sleep',
    ], 'Pipes connect command input and output.'),
    QuizQuestion('cat is commonly used to:', [
      'Print file content',
      'Create a network route',
      'Stop a service',
    ], 'cat concatenates and prints file content.'),
    QuizQuestion('sort arranges:', [
      'Input lines into order',
      'Disk sectors',
      'User passwords',
    ], 'sort can order lines by text or a key.'),
  ],
  'linux_users_permissions': [
    QuizQuestion('chmod changes:', [
      'File or directory permissions',
      'The Linux kernel version',
      'DNS records',
    ], 'chmod modifies mode bits.'),
    QuizQuestion(
      'The rwx permissions represent:',
      ['Read, write and execute', 'Root, web and XML', 'Route, wait and exit'],
      'The letters identify basic permission types.',
    ),
    QuizQuestion('chown changes:', [
      'File ownership',
      'File content',
      'Network speed',
    ], 'chown changes owner or group.'),
    QuizQuestion('A group allows:', [
      'Shared access for multiple users',
      'Only the root account',
      'A deleted file to return',
    ], 'Groups assign common permissions to members.'),
  ],
  'linux_processes_services': [
    QuizQuestion('ps shows:', [
      'Running process information',
      'Network DNS records',
      'Filesystem free space',
    ], 'ps reports process state and details.'),
    QuizQuestion('systemctl manages:', [
      'systemd services',
      'Only file names',
      'User passwords',
    ], 'systemctl controls systemd units.'),
    QuizQuestion(
      'The top command shows:',
      [
        'Live process activity',
        'Static IP configuration',
        'Package signatures',
      ],
      'top displays changing process and resource data.',
    ),
    QuizQuestion('A zombie process is:', [
      'Terminated but not reaped',
      'Running with no memory',
      'A kernel module always',
    ], 'Its entry remains until the parent reaps it.'),
  ],
  'linux_package_management': [
    QuizQuestion(
      'A package manager installs:',
      [
        'Software and dependencies',
        'CPU instructions directly',
        'A network cable',
      ],
      'Package managers resolve and install packages.',
    ),
    QuizQuestion(
      'apt is commonly used on:',
      ['Debian-based distributions', 'A Cisco switch', 'A web browser'],
      'apt manages packages on Debian and related systems.',
    ),
    QuizQuestion(
      'Package repositories provide:',
      [
        'Approved software packages',
        'Only empty directories',
        'Only user passwords',
      ],
      'Repositories distribute and track package files.',
    ),
    QuizQuestion(
      'Before upgrading packages, you should:',
      [
        'Review pending changes and maintenance needs',
        'Delete all logs',
        'Remove every service',
      ],
      'Updates can affect running systems and require planning.',
    ),
  ],
  'linux_networking_commands': [
    QuizQuestion('ip addr shows:', [
      'Network interface addresses',
      'Package versions',
      'User shell history',
    ], 'ip addr reports interface address state.'),
    QuizQuestion('ping tests:', [
      'Basic IP reachability',
      'A file’s permissions',
      'A database schema',
    ], 'ping sends ICMP echo requests.'),
    QuizQuestion('ss displays:', [
      'Socket and listening-port information',
      'Screen settings',
      'Service passwords',
    ], 'ss inspects network sockets.'),
    QuizQuestion(
      'A route table determines:',
      [
        'Where network traffic is sent',
        'Where shell aliases are saved',
        'Which files are executable',
      ],
      'Routes select next hops for destination networks.',
    ),
  ],
  'linux_logs_monitoring': [
    QuizQuestion('journalctl reads:', [
      'systemd journal logs',
      'Binary package data',
      'Screen resolution',
    ], 'journalctl queries journal records.'),
    QuizQuestion('disk free space is shown by:', [
      'df',
      'chmod',
      'grep',
    ], 'df reports filesystem capacity and use.'),
    QuizQuestion(
      'Memory use can be inspected with:',
      ['free', 'cat', 'cd'],
      'free summarizes memory usage and availability.',
    ),
    QuizQuestion('Log rotation prevents:', [
      'Log files from growing without limit',
      'CPU frequency changes',
      'Package removal',
    ], 'Rotation archives and limits log size.'),
  ],
  'linux_ssh_and_firewall': [
    QuizQuestion('SSH provides:', [
      'Encrypted remote command-line access',
      'A file system format',
      'A package repository',
    ], 'SSH encrypts remote login traffic.'),
    QuizQuestion(
      'Key-based SSH authentication uses:',
      [
        'A public and private key pair',
        'Only a monitor name',
        'A shared notebook',
      ],
      'The server holds the public key and the user holds the private key.',
    ),
    QuizQuestion('A firewall filters:', [
      'Network traffic using rules',
      'User document fonts',
      'Kernel source comments',
    ], 'Firewall rules allow or deny traffic.'),
    QuizQuestion('The SSH private key should:', [
      'Be protected from unauthorized access',
      'Be shared publicly',
      'Be stored in plain email',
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
      'File compression',
      'DNS lookup',
    ], 'if chooses commands based on conditions.'),
    QuizQuestion('A loop repeats:', [
      'Commands over items or a count',
      'A firewall rule forever',
      'A disk partition',
    ], 'Loops automate repeated operations.'),
    QuizQuestion(
      'A script should handle:',
      [
        'Errors and invalid inputs',
        'All traffic as trusted',
        'Every password as public',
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
