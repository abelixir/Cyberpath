import 'networking_quiz_questions.dart';
import 'pentest_quiz_questions.dart';
import 'soc_analyst_quiz_questions.dart';
import 'web_security_quiz_questions.dart';
import 'linux_sysadmin_quiz_questions.dart';

class QuizQuestion {
  const QuizQuestion(
    this.question,
    this.options,
    this.explanation, {
    required this.correctAnswer,
  });

  final String question;
  final List<String> options;
  final String explanation;
  final String correctAnswer;
}

const quizQuestions = <String, List<QuizQuestion>>{
  'what_is_cybersecurity': [
    QuizQuestion(
      'What is the main goal of cybersecurity?',
      [
        'Protect systems, networks, and information from unauthorized access or disruption',
        'Keep every service available regardless of cost or risk',
        'Prevent all users from changing stored information',
      ],
      'Cybersecurity manages risks to digital assets; it balances confidentiality, integrity, and availability rather than maximizing only one.',
      correctAnswer:
          'Protect systems, networks, and information from unauthorized access or disruption',
    ),
    QuizQuestion(
      'What is a vulnerability?',
      [
        'A weakness that could be used to cause harm',
        'An event or actor that may cause harm',
        'A safeguard that reduces the chance or impact of harm',
      ],
      'A vulnerability is a weakness; a threat may exploit it, while a control helps reduce the associated risk.',
      correctAnswer: 'A weakness that could be used to cause harm',
    ),
    QuizQuestion(
      'Who is responsible for security in an organization?',
      [
        'People across the organization share responsibility in their roles',
        'The security team owns every security decision',
        'Only senior leaders are responsible for security',
      ],
      'Security is shared: teams set controls and users follow safe practices, while leadership remains accountable for risk decisions.',
      correctAnswer:
          'People across the organization share responsibility in their roles',
    ),
    QuizQuestion(
      'Which of these is an asset to protect?',
      [
        'Customer records',
        'A suspicious email received by staff',
        'A malware sample',
      ],
      'Customer records are information of value; a suspicious message or malware sample is typically a threat artifact.',
      correctAnswer: 'Customer records',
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
      correctAnswer: 'Confidentiality, Integrity, Availability',
    ),
    QuizQuestion(
      'Encrypting a file mainly protects its:',
      ['Confidentiality', 'Integrity', 'Availability'],
      'Only people with the key can read it.',
      correctAnswer: 'Confidentiality',
    ),
    QuizQuestion(
      'An attacker secretly changes a bank balance. What is violated?',
      ['Integrity', 'Availability', 'Confidentiality'],
      'Integrity means data is not altered without authorization.',
      correctAnswer: 'Integrity',
    ),
    QuizQuestion(
      'A website is knocked offline by a flood of traffic. What is affected?',
      ['Availability', 'Integrity', 'Confidentiality'],
      'Legitimate users can no longer reach the service.',
      correctAnswer: 'Availability',
    ),
  ],
  'types_of_cybersecurity': [
    QuizQuestion(
      'Firewalls and traffic monitoring belong to:',
      ['Network security', 'Physical security', 'Application design'],
      'Network security protects data moving between systems.',
      correctAnswer: 'Network security',
    ),
    QuizQuestion(
      'Fixing SQL injection in a web app is part of:',
      ['Application security', 'Network cabling', 'Physical security'],
      'Application security removes flaws in software.',
      correctAnswer: 'Application security',
    ),
    QuizQuestion(
      'Protecting laptops and phones is called:',
      ['Endpoint security', 'Cloud billing', 'Routing'],
      'Endpoints are the devices people use.',
      correctAnswer: 'Endpoint security',
    ),
    QuizQuestion(
      'In cloud services, security is:',
      [
        'Shared between provider and customer',
        'Only the provider’s job',
        'Not needed',
      ],
      'This is known as the shared responsibility model.',
      correctAnswer: 'Shared between provider and customer',
    ),
  ],
  'cybersecurity_threats': [
    QuizQuestion(
      'A fake email asking for your password is:',
      ['Phishing', 'A firewall', 'Encryption'],
      'Phishing tricks people into giving away information.',
      correctAnswer: 'Phishing',
    ),
    QuizQuestion(
      'Ransomware usually:',
      [
        'Locks or encrypts data and demands payment',
        'Speeds up a device',
        'Updates software',
      ],
      'Offline backups reduce its impact.',
      correctAnswer: 'Locks or encrypts data and demands payment',
    ),
    QuizQuestion(
      'Malware that disguises itself as a useful program is a:',
      ['Trojan', 'Worm', 'Ransomware'],
      'The user installs it believing it is safe.',
      correctAnswer: 'Trojan',
    ),
    QuizQuestion(
      'A DDoS attack mainly tries to:',
      [
        'Overwhelm a service so it becomes unavailable',
        'Use one account to access another service',
        'Change a local file without affecting service availability',
      ],
      'Many sources send traffic at the same time.',
      correctAnswer: 'Overwhelm a service so it becomes unavailable',
    ),
  ],
  'authentication_authorization': [
    QuizQuestion(
      'Authentication answers which question?',
      [
        'Who are you?',
        'What may you do?',
        'Which resource should be available?',
      ],
      'It verifies identity.',
      correctAnswer: 'Who are you?',
    ),
    QuizQuestion(
      'Authorization decides:',
      [
        'What a verified user is allowed to do',
        'Whether a password is long',
        'Where data is backed up',
      ],
      'It follows authentication.',
      correctAnswer: 'What a verified user is allowed to do',
    ),
    QuizQuestion(
      'Which is multi-factor authentication?',
      [
        'Password plus a code from your phone',
        'Two different passwords',
        'A username and a password',
      ],
      'The factors must be of different kinds.',
      correctAnswer: 'Password plus a code from your phone',
    ),
    QuizQuestion(
      'Least privilege means:',
      [
        'Giving only the access needed for the task',
        'Giving everyone admin rights',
        'Removing all passwords',
      ],
      'It limits damage if an account is compromised.',
      correctAnswer: 'Giving only the access needed for the task',
    ),
  ],
  'encryption_fundamentals': [
    QuizQuestion(
      'Symmetric encryption uses:',
      [
        'The same key to encrypt and decrypt',
        'No key',
        'A public and private key pair',
      ],
      'Both sides must share the secret key.',
      correctAnswer: 'The same key to encrypt and decrypt',
    ),
    QuizQuestion(
      'In public-key encryption, which key stays secret?',
      ['Private key', 'Public key', 'Both are published'],
      'The public key can be shared freely.',
      correctAnswer: 'Private key',
    ),
    QuizQuestion(
      'Hashing is:',
      [
        'A one-way transformation',
        'Reversible with the same key',
        'A type of firewall',
      ],
      'It is used to check integrity.',
      correctAnswer: 'A one-way transformation',
    ),
    QuizQuestion(
      'HTTPS protects data mainly using:',
      ['TLS', 'FTP', 'DHCP'],
      'TLS encrypts traffic between browser and server.',
      correctAnswer: 'TLS',
    ),
  ],
  'security_policies_risk': [
    QuizQuestion(
      'A security policy is:',
      [
        'A documented set of rules for protecting assets',
        'A technical control that blocks malicious files',
        'A configuration record for a single network device',
      ],
      'It sets expectations and responsibilities.',
      correctAnswer: 'A documented set of rules for protecting assets',
    ),
    QuizQuestion(
      'Risk is usually judged by:',
      [
        'Likelihood and impact',
        'Asset value and control count alone',
        'Incident frequency without considering impact',
      ],
      'Likelihood and impact help prioritize risk; asset value and control status can inform those judgments but are not a complete measure by themselves.',
      correctAnswer: 'Likelihood and impact',
    ),
    QuizQuestion(
      'Buying cyber insurance is an example of:',
      ['Transferring risk', 'Avoiding risk', 'Ignoring risk'],
      'Part of the financial loss moves to another party.',
      correctAnswer: 'Transferring risk',
    ),
    QuizQuestion(
      'Adding controls to reduce a risk is called:',
      ['Mitigation', 'Acceptance', 'Escalation'],
      'Mitigation lowers likelihood or impact.',
      correctAnswer: 'Mitigation',
    ),
  ],
  'common_security_technologies': [
    QuizQuestion(
      'A firewall:',
      [
        'Filters network traffic using rules',
        'Detects suspicious behavior but does not enforce traffic rules',
        'Correlates events from multiple systems',
      ],
      'It allows or blocks connections.',
      correctAnswer: 'Filters network traffic using rules',
    ),
    QuizQuestion(
      'A VPN mainly:',
      [
        'Creates an encrypted tunnel over a network',
        'Removes all malware',
        'Increases storage',
      ],
      'It protects traffic in transit.',
      correctAnswer: 'Creates an encrypted tunnel over a network',
    ),
    QuizQuestion(
      'An intrusion detection system:',
      [
        'Alerts on suspicious activity',
        'Filters traffic according to an allow/deny policy',
        'Assigns addresses to network clients',
      ],
      'Detection raises alerts; prevention can also block.',
      correctAnswer: 'Alerts on suspicious activity',
    ),
    QuizQuestion(
      'Antivirus software is designed to:',
      [
        'Detect and remove malware',
        'Speed up the internet',
        'Create backups only',
      ],
      'It must be kept updated.',
      correctAnswer: 'Detect and remove malware',
    ),
  ],
  'password_security': [
    QuizQuestion(
      'Which password practice is best?',
      [
        'A long, unique passphrase per account',
        'One short password everywhere',
        'Your birth date',
      ],
      'Length and uniqueness matter most.',
      correctAnswer: 'A long, unique passphrase per account',
    ),
    QuizQuestion(
      'A password manager:',
      [
        'Stores and generates unique passwords',
        'Shares passwords publicly',
        'Replaces updates',
      ],
      'You only need to remember one strong password.',
      correctAnswer: 'Stores and generates unique passwords',
    ),
    QuizQuestion(
      'Trying leaked passwords on other sites is:',
      ['Credential stuffing', 'Patching', 'Hashing'],
      'Reused passwords make it work.',
      correctAnswer: 'Credential stuffing',
    ),
    QuizQuestion(
      'Websites should store passwords as:',
      ['Salted, slow hashes', 'Plain text', 'Screenshots'],
      'This makes stolen data harder to crack.',
      correctAnswer: 'Salted, slow hashes',
    ),
  ],
  'social_engineering_awareness': [
    QuizQuestion(
      'Social engineering targets mainly:',
      [
        'People and the decisions they make',
        'Network protocols without user interaction',
        'Software dependencies only',
      ],
      'Social engineering manipulates trust or behavior, often as one part of a broader attack.',
      correctAnswer: 'People and the decisions they make',
    ),
    QuizQuestion(
      'A caller urgently asks for your login code. You should:',
      [
        'Refuse and verify through an official channel',
        'Share it quickly',
        'Post it in a group',
      ],
      'Urgency is a common warning sign.',
      correctAnswer: 'Refuse and verify through an official channel',
    ),
    QuizQuestion(
      'Phishing aimed at a specific person is:',
      ['Spear phishing', 'Spam filtering', 'Port scanning'],
      'It uses personal details to look convincing.',
      correctAnswer: 'Spear phishing',
    ),
    QuizQuestion(
      'Following someone through a secured door is:',
      ['Tailgating', 'Spoofing', 'Sniffing'],
      'It bypasses physical access control.',
      correctAnswer: 'Tailgating',
    ),
  ],
  'personal_device_security': [
    QuizQuestion(
      'Why install updates promptly?',
      [
        'They fix known vulnerabilities',
        'They only change colours',
        'They delete backups',
      ],
      'Attackers target unpatched devices.',
      correctAnswer: 'They fix known vulnerabilities',
    ),
    QuizQuestion(
      'What protects data if your phone is stolen?',
      [
        'Screen lock and device encryption',
        'A screen lock without device encryption',
        'A cloud backup without a device access control',
      ],
      'A strong screen lock and device encryption reduce the chance that stored data can be read; backups support recovery but do not protect the stolen device itself.',
      correctAnswer: 'Screen lock and device encryption',
    ),
    QuizQuestion(
      'Where should you get apps?',
      ['Official app stores', 'Links in random messages', 'Unknown pop-ups'],
      'Official stores screen apps, though not perfectly.',
      correctAnswer: 'Official app stores',
    ),
    QuizQuestion(
      'A good backup is:',
      [
        'Regular and kept separately from the device',
        'Made once, years ago',
        'Stored only on the same phone',
      ],
      'A separate copy survives loss or ransomware.',
      correctAnswer: 'Regular and kept separately from the device',
    ),
  ],
  ...networkingQuizQuestions,
  ...pentestQuizQuestions,
  ...socAnalystQuizQuestions,
  ...webSecurityQuizQuestions,
  ...linuxSysadminQuizQuestions,
};
