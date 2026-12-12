import 'networking_quiz_questions.dart';
import 'pentest_quiz_questions.dart';
import 'soc_analyst_quiz_questions.dart';
import 'web_security_quiz_questions.dart';
import 'linux_sysadmin_quiz_questions.dart';

class QuizQuestion {
  const QuizQuestion(this.question, this.options, this.explanation);

  final String question;

  /// The first option is the correct one. The screen shuffles them.
  final List<String> options;
  final String explanation;
}

const quizQuestions = <String, List<QuizQuestion>>{
  'what_is_cybersecurity': [
    QuizQuestion(
      'What is the main goal of cybersecurity?',
      [
        'Protect systems, networks and data from attacks',
        'Make computers run faster',
        'Design websites',
      ],
      'Cybersecurity protects digital assets from attack, damage and unauthorized access.',
    ),
    QuizQuestion('What is a vulnerability?', [
      'A weakness that can be exploited',
      'A person who attacks a system',
      'A backup copy of data',
    ], 'A threat takes advantage of a vulnerability.'),
    QuizQuestion(
      'Who is responsible for security in an organization?',
      ['Everyone who uses its systems', 'Only the IT team', 'Only managers'],
      'One careless user can expose the whole organization.',
    ),
    QuizQuestion(
      'Which of these is an asset to protect?',
      ['Customer records', 'A phishing email', 'A computer virus'],
      'An asset is anything of value to the organization.',
    ),
  ],
  'cia_triad': [
    QuizQuestion(
      'What does CIA stand for in security?',
      [
        'Confidentiality, Integrity, Availability',
        'Control, Identity, Access',
        'Cyber, Internet, Application',
      ],
      'These are the three core security goals.',
    ),
    QuizQuestion(
      'Encrypting a file mainly protects its:',
      ['Confidentiality', 'Availability', 'Speed'],
      'Only people with the key can read it.',
    ),
    QuizQuestion(
      'An attacker secretly changes a bank balance. What is violated?',
      ['Integrity', 'Availability', 'Confidentiality'],
      'Integrity means data is not altered without authorization.',
    ),
    QuizQuestion(
      'A website is knocked offline by a flood of traffic. What is affected?',
      ['Availability', 'Integrity', 'Confidentiality'],
      'Legitimate users can no longer reach the service.',
    ),
  ],
  'types_of_cybersecurity': [
    QuizQuestion(
      'Firewalls and traffic monitoring belong to:',
      ['Network security', 'Physical security', 'Application design'],
      'Network security protects data moving between systems.',
    ),
    QuizQuestion(
      'Fixing SQL injection in a web app is part of:',
      ['Application security', 'Network cabling', 'Physical security'],
      'Application security removes flaws in software.',
    ),
    QuizQuestion(
      'Protecting laptops and phones is called:',
      ['Endpoint security', 'Cloud billing', 'Routing'],
      'Endpoints are the devices people use.',
    ),
    QuizQuestion(
      'In cloud services, security is:',
      [
        'Shared between provider and customer',
        'Only the provider’s job',
        'Not needed',
      ],
      'This is known as the shared responsibility model.',
    ),
  ],
  'cybersecurity_threats': [
    QuizQuestion(
      'A fake email asking for your password is:',
      ['Phishing', 'A firewall', 'Encryption'],
      'Phishing tricks people into giving away information.',
    ),
    QuizQuestion('Ransomware usually:', [
      'Locks or encrypts data and demands payment',
      'Speeds up a device',
      'Updates software',
    ], 'Offline backups reduce its impact.'),
    QuizQuestion(
      'Malware that disguises itself as a useful program is a:',
      ['Trojan', 'Patch', 'Proxy'],
      'The user installs it believing it is safe.',
    ),
    QuizQuestion(
      'A DDoS attack mainly tries to:',
      [
        'Overwhelm a service so it becomes unavailable',
        'Guess one password',
        'Back up a server',
      ],
      'Many sources send traffic at the same time.',
    ),
  ],
  'authentication_authorization': [
    QuizQuestion('Authentication answers which question?', [
      'Who are you?',
      'What may you do?',
      'How fast is the network?',
    ], 'It verifies identity.'),
    QuizQuestion('Authorization decides:', [
      'What a verified user is allowed to do',
      'Whether a password is long',
      'Where data is backed up',
    ], 'It follows authentication.'),
    QuizQuestion(
      'Which is multi-factor authentication?',
      [
        'Password plus a code from your phone',
        'Two different passwords',
        'A username and a password',
      ],
      'The factors must be of different kinds.',
    ),
    QuizQuestion('Least privilege means:', [
      'Giving only the access needed for the task',
      'Giving everyone admin rights',
      'Removing all passwords',
    ], 'It limits damage if an account is compromised.'),
  ],
  'encryption_fundamentals': [
    QuizQuestion('Symmetric encryption uses:', [
      'The same key to encrypt and decrypt',
      'No key',
      'A public and private key pair',
    ], 'Both sides must share the secret key.'),
    QuizQuestion(
      'In public-key encryption, which key stays secret?',
      ['Private key', 'Public key', 'Both are published'],
      'The public key can be shared freely.',
    ),
    QuizQuestion('Hashing is:', [
      'A one-way transformation',
      'Reversible with the same key',
      'A type of firewall',
    ], 'It is used to check integrity.'),
    QuizQuestion(
      'HTTPS protects data mainly using:',
      ['TLS', 'FTP', 'DHCP'],
      'TLS encrypts traffic between browser and server.',
    ),
  ],
  'security_policies_risk': [
    QuizQuestion('A security policy is:', [
      'A documented set of rules for protecting assets',
      'An antivirus program',
      'A network cable',
    ], 'It sets expectations and responsibilities.'),
    QuizQuestion('Risk is usually judged by:', [
      'Likelihood and impact',
      'Cost of laptops',
      'Number of employees only',
    ], 'Both decide how urgent a risk is.'),
    QuizQuestion(
      'Buying cyber insurance is an example of:',
      ['Transferring risk', 'Avoiding risk', 'Ignoring risk'],
      'Part of the financial loss moves to another party.',
    ),
    QuizQuestion(
      'Adding controls to reduce a risk is called:',
      ['Mitigation', 'Acceptance', 'Escalation'],
      'Mitigation lowers likelihood or impact.',
    ),
  ],
  'common_security_technologies': [
    QuizQuestion('A firewall:', [
      'Filters network traffic using rules',
      'Stores passwords',
      'Repairs hardware',
    ], 'It allows or blocks connections.'),
    QuizQuestion('A VPN mainly:', [
      'Creates an encrypted tunnel over a network',
      'Removes all malware',
      'Increases storage',
    ], 'It protects traffic in transit.'),
    QuizQuestion(
      'An intrusion detection system:',
      [
        'Alerts on suspicious activity',
        'Writes software',
        'Assigns IP addresses',
      ],
      'Detection raises alerts; prevention can also block.',
    ),
    QuizQuestion('Antivirus software is designed to:', [
      'Detect and remove malware',
      'Speed up the internet',
      'Create backups only',
    ], 'It must be kept updated.'),
  ],
  'password_security': [
    QuizQuestion('Which password practice is best?', [
      'A long, unique passphrase per account',
      'One short password everywhere',
      'Your birth date',
    ], 'Length and uniqueness matter most.'),
    QuizQuestion('A password manager:', [
      'Stores and generates unique passwords',
      'Shares passwords publicly',
      'Replaces updates',
    ], 'You only need to remember one strong password.'),
    QuizQuestion(
      'Trying leaked passwords on other sites is:',
      ['Credential stuffing', 'Patching', 'Hashing'],
      'Reused passwords make it work.',
    ),
    QuizQuestion(
      'Websites should store passwords as:',
      ['Salted, slow hashes', 'Plain text', 'Screenshots'],
      'This makes stolen data harder to crack.',
    ),
  ],
  'social_engineering_awareness': [
    QuizQuestion('Social engineering targets mainly:', [
      'People',
      'Cables',
      'Processors',
    ], 'It manipulates trust.'),
    QuizQuestion(
      'A caller urgently asks for your login code. You should:',
      [
        'Refuse and verify through an official channel',
        'Share it quickly',
        'Post it in a group',
      ],
      'Urgency is a common warning sign.',
    ),
    QuizQuestion(
      'Phishing aimed at a specific person is:',
      ['Spear phishing', 'Spam filtering', 'Port scanning'],
      'It uses personal details to look convincing.',
    ),
    QuizQuestion(
      'Following someone through a secured door is:',
      ['Tailgating', 'Spoofing', 'Sniffing'],
      'It bypasses physical access control.',
    ),
  ],
  'personal_device_security': [
    QuizQuestion('Why install updates promptly?', [
      'They fix known vulnerabilities',
      'They only change colours',
      'They delete backups',
    ], 'Attackers target unpatched devices.'),
    QuizQuestion(
      'What protects data if your phone is stolen?',
      [
        'Screen lock and device encryption',
        'A bright wallpaper',
        'Public Wi-Fi',
      ],
      'They block access to stored data.',
    ),
    QuizQuestion(
      'Where should you get apps?',
      ['Official app stores', 'Links in random messages', 'Unknown pop-ups'],
      'Official stores screen apps, though not perfectly.',
    ),
    QuizQuestion('A good backup is:', [
      'Regular and kept separately from the device',
      'Made once, years ago',
      'Stored only on the same phone',
    ], 'A separate copy survives loss or ransomware.'),
  ],
  ...networkingQuizQuestions,
  ...pentestQuizQuestions,
  ...socAnalystQuizQuestions,
  ...webSecurityQuizQuestions,
  ...linuxSysadminQuizQuestions,
};
