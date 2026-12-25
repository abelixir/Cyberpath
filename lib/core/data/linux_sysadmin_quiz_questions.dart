import 'quiz_questions.dart';

const linuxSysadminQuizQuestions = <String, List<QuizQuestion>>{
  'linux_filesystem_navigation': [
    QuizQuestion(
      'The Linux root directory is:',
      ['/', 'C:\\', '~'],
      'The slash represents the filesystem root.',
      correctAnswer: '/',
    ),
    QuizQuestion(
      'Which command changes directory?',
      ['cd', 'ls', 'pwd'],
      'cd changes the working directory.',
      correctAnswer: 'cd',
    ),
    QuizQuestion(
      'The pwd command shows:',
      ['The current directory', 'Installed packages', 'Running processes'],
      'pwd prints the current working directory.',
      correctAnswer: 'The current directory',
    ),
    QuizQuestion(
      'An absolute path starts at:',
      ['The root directory', 'The home folder only', 'The last command'],
      'Absolute paths begin from /.',
      correctAnswer: 'The root directory',
    ),
  ],
  'linux_files_text_processing': [
    QuizQuestion(
      'grep is used to:',
      ['Search text patterns', 'Change a user password', 'Configure a route'],
      'grep filters lines matching patterns.',
      correctAnswer: 'Search text patterns',
    ),
    QuizQuestion(
      'The pipe symbol sends:',
      [
        'One command’s output to another',
        'A log file to an editor',
        'A process to the background',
      ],
      'Pipes connect command input and output.',
      correctAnswer: 'One command’s output to another',
    ),
    QuizQuestion(
      'cat is commonly used to:',
      [
        'Print file content',
        'Inspect a network route',
        'Stop a running process',
      ],
      'cat concatenates and prints file content.',
      correctAnswer: 'Print file content',
    ),
    QuizQuestion(
      'sort arranges:',
      [
        'Input lines into order',
        'System configuration files',
        'Package dependency lists',
      ],
      'sort can order lines by text or a key.',
      correctAnswer: 'Input lines into order',
    ),
  ],
  'linux_users_permissions': [
    QuizQuestion(
      'chmod changes:',
      [
        'File or directory permissions',
        'The Linux kernel version',
        'System package records',
      ],
      'chmod modifies mode bits.',
      correctAnswer: 'File or directory permissions',
    ),
    QuizQuestion(
      'The rwx permissions represent:',
      [
        'Read, write and execute',
        'Owner, group and other',
        'Route, wait and exit',
      ],
      'The letters identify basic permission types.',
      correctAnswer: 'Read, write and execute',
    ),
    QuizQuestion(
      'chown changes:',
      ['File ownership', 'File system labels', 'Network interface names'],
      'chown changes owner or group.',
      correctAnswer: 'File ownership',
    ),
    QuizQuestion(
      'A group allows:',
      [
        'Shared access for multiple users',
        'Only the file owner',
        'A removed directory to return',
      ],
      'Groups assign common permissions to members.',
      correctAnswer: 'Shared access for multiple users',
    ),
  ],
  'linux_processes_services': [
    QuizQuestion(
      'ps shows:',
      [
        'Running process information',
        'Network DNS records',
        'Filesystem mount points',
      ],
      'ps reports process state and details.',
      correctAnswer: 'Running process information',
    ),
    QuizQuestion(
      'systemctl manages:',
      ['systemd services', 'Package unit files', 'User login sessions'],
      'systemctl controls systemd units.',
      correctAnswer: 'systemd services',
    ),
    QuizQuestion(
      'The top command shows:',
      [
        'Live process activity',
        'Static IP configuration',
        'Package repository names',
      ],
      'top displays changing process and resource data.',
      correctAnswer: 'Live process activity',
    ),
    QuizQuestion(
      'A zombie process is:',
      [
        'Terminated but not reaped',
        'Running in the background',
        'A kernel process only',
      ],
      'Its entry remains until the parent reaps it.',
      correctAnswer: 'Terminated but not reaped',
    ),
  ],
  'linux_package_management': [
    QuizQuestion(
      'A package manager installs:',
      [
        'Software and dependencies',
        'A repository signing key without installing software',
        'A service configuration without resolving dependencies',
      ],
      'Package managers resolve and install packages.',
      correctAnswer: 'Software and dependencies',
    ),
    QuizQuestion(
      'apt is commonly used on:',
      ['Debian-based distributions', 'Network appliances', 'Web browsers'],
      'apt manages packages on Debian and related systems.',
      correctAnswer: 'Debian-based distributions',
    ),
    QuizQuestion(
      'Package repositories provide:',
      [
        'Approved software packages',
        'Encrypted remote login sessions',
        'User account databases',
      ],
      'Repositories distribute and track package files.',
      correctAnswer: 'Approved software packages',
    ),
    QuizQuestion(
      'Before upgrading packages, you should:',
      [
        'Review pending changes and maintenance needs',
        'Stop all running services before every update',
        'Disable security monitoring before applying updates',
      ],
      'Updates can affect running systems and require planning.',
      correctAnswer: 'Review pending changes and maintenance needs',
    ),
  ],
  'linux_networking_commands': [
    QuizQuestion(
      'ip addr shows:',
      [
        'Network interface addresses',
        'Package configuration files',
        'User shell preferences',
      ],
      'ip addr reports interface address state.',
      correctAnswer: 'Network interface addresses',
    ),
    QuizQuestion(
      'ping tests:',
      [
        'Basic IP reachability',
        'DNS name resolution',
        'Whether a specific TCP port accepts connections',
      ],
      'ping sends ICMP echo requests.',
      correctAnswer: 'Basic IP reachability',
    ),
    QuizQuestion(
      'ss displays:',
      [
        'Socket and listening-port information',
        'Interface address and link state',
        'Process CPU and memory usage',
      ],
      'ss inspects network sockets.',
      correctAnswer: 'Socket and listening-port information',
    ),
    QuizQuestion(
      'A route table determines:',
      [
        'Where network traffic is sent',
        'Where shell variables are saved',
        'Which processes are running',
      ],
      'Routes select next hops for destination networks.',
      correctAnswer: 'Where network traffic is sent',
    ),
  ],
  'linux_logs_monitoring': [
    QuizQuestion(
      'journalctl reads:',
      [
        'systemd journal logs',
        'Binary package metadata',
        'Network route tables',
      ],
      'journalctl queries journal records.',
      correctAnswer: 'systemd journal logs',
    ),
    QuizQuestion(
      'disk free space is shown by:',
      ['df', 'du', 'mount'],
      'df reports filesystem capacity and use.',
      correctAnswer: 'df',
    ),
    QuizQuestion(
      'Memory use can be inspected with:',
      ['free', 'df', 'ping'],
      'free summarizes memory usage and availability.',
      correctAnswer: 'free',
    ),
    QuizQuestion(
      'Log rotation prevents:',
      [
        'Log files from growing without limit',
        'CPU load increases during log collection',
        'Package cache removal during system updates',
      ],
      'Rotation archives and limits log size.',
      correctAnswer: 'Log files from growing without limit',
    ),
  ],
  'linux_ssh_and_firewall': [
    QuizQuestion(
      'SSH provides:',
      [
        'Encrypted remote command-line access',
        'A DNS lookup service',
        'A package archive format',
      ],
      'SSH encrypts remote login traffic.',
      correctAnswer: 'Encrypted remote command-line access',
    ),
    QuizQuestion(
      'Key-based SSH authentication uses:',
      [
        'A public and private key pair',
        'Only a password manager',
        'A shared account password',
      ],
      'The server holds the public key and the user holds the private key.',
      correctAnswer: 'A public and private key pair',
    ),
    QuizQuestion(
      'A firewall filters:',
      [
        'Network traffic using rules',
        'User authentication credentials',
        'Software package signatures',
      ],
      'Firewall policy allows or denies network traffic according to configured rules.',
      correctAnswer: 'Network traffic using rules',
    ),
    QuizQuestion(
      'The SSH private key should:',
      [
        'Be protected from unauthorized access',
        'Be shared publicly',
        'Be copied to public paste sites',
      ],
      'A private key grants account access.',
      correctAnswer: 'Be protected from unauthorized access',
    ),
  ],
  'linux_bash_scripting': [
    QuizQuestion(
      'A Bash variable is assigned with:',
      ['NAME=value', 'NAME == value', 'set-name value'],
      'Assignment uses no spaces around the equals sign.',
      correctAnswer: 'NAME=value',
    ),
    QuizQuestion(
      'An if statement is used for:',
      ['Conditional execution', 'Log file filtering', 'DNS configuration'],
      'if chooses commands based on conditions.',
      correctAnswer: 'Conditional execution',
    ),
    QuizQuestion(
      'A loop repeats:',
      [
        'Commands over items or a count',
        'A firewall update for each configured rule',
        'A disk backup for each selected target',
      ],
      'Loops automate repeated operations.',
      correctAnswer: 'Commands over items or a count',
    ),
    QuizQuestion(
      'A script should handle:',
      [
        'Errors and invalid inputs',
        'All external input as trusted',
        'Every secret as reusable',
      ],
      'Safe scripts validate inputs and failure states.',
      correctAnswer: 'Errors and invalid inputs',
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
      correctAnswer: 'Reducing unnecessary exposure and risk',
    ),
    QuizQuestion(
      'Security updates should be:',
      [
        'Applied through a controlled process',
        'Ignored indefinitely',
        'Downloaded only once a year',
      ],
      'Timely patching reduces known risk.',
      correctAnswer: 'Applied through a controlled process',
    ),
    QuizQuestion(
      'Unused services should:',
      [
        'Be disabled or removed',
        'Be given public access',
        'Always remain running',
      ],
      'Fewer services reduce the attack surface.',
      correctAnswer: 'Be disabled or removed',
    ),
    QuizQuestion(
      'A hardening change should be:',
      [
        'Documented and verified',
        'Kept secret without records',
        'Applied without testing',
      ],
      'Verification and records support reliable administration.',
      correctAnswer: 'Documented and verified',
    ),
  ],
};
