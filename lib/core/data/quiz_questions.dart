class QuizQuestion {
  const QuizQuestion(this.question, this.options, this.explanation);

  final String question;

  /// The first option is the correct one. The screen shuffles them.
  final List<String> options;
  final String explanation;
}

const quizQuestions = <String, List<QuizQuestion>>{
  'what_is_cybersecurity': [
    QuizQuestion('What is the main goal of cybersecurity?', ['Protect systems, networks and data from attacks', 'Make computers run faster', 'Design websites'], 'Cybersecurity protects digital assets from attack, damage and unauthorized access.'),
    QuizQuestion('What is a vulnerability?', ['A weakness that can be exploited', 'A person who attacks a system', 'A backup copy of data'], 'A threat takes advantage of a vulnerability.'),
    QuizQuestion('Who is responsible for security in an organization?', ['Everyone who uses its systems', 'Only the IT team', 'Only managers'], 'One careless user can expose the whole organization.'),
    QuizQuestion('Which of these is an asset to protect?', ['Customer records', 'A phishing email', 'A computer virus'], 'An asset is anything of value to the organization.'),
  ],
  'cia_triad': [
    QuizQuestion('What does CIA stand for in security?', ['Confidentiality, Integrity, Availability', 'Control, Identity, Access', 'Cyber, Internet, Application'], 'These are the three core security goals.'),
    QuizQuestion('Encrypting a file mainly protects its:', ['Confidentiality', 'Availability', 'Speed'], 'Only people with the key can read it.'),
    QuizQuestion('An attacker secretly changes a bank balance. What is violated?', ['Integrity', 'Availability', 'Confidentiality'], 'Integrity means data is not altered without authorization.'),
    QuizQuestion('A website is knocked offline by a flood of traffic. What is affected?', ['Availability', 'Integrity', 'Confidentiality'], 'Legitimate users can no longer reach the service.'),
  ],
  'types_of_cybersecurity': [
    QuizQuestion('Firewalls and traffic monitoring belong to:', ['Network security', 'Physical security', 'Application design'], 'Network security protects data moving between systems.'),
    QuizQuestion('Fixing SQL injection in a web app is part of:', ['Application security', 'Network cabling', 'Physical security'], 'Application security removes flaws in software.'),
    QuizQuestion('Protecting laptops and phones is called:', ['Endpoint security', 'Cloud billing', 'Routing'], 'Endpoints are the devices people use.'),
    QuizQuestion('In cloud services, security is:', ['Shared between provider and customer', 'Only the provider’s job', 'Not needed'], 'This is known as the shared responsibility model.'),
  ],
  'cybersecurity_threats': [
    QuizQuestion('A fake email asking for your password is:', ['Phishing', 'A firewall', 'Encryption'], 'Phishing tricks people into giving away information.'),
    QuizQuestion('Ransomware usually:', ['Locks or encrypts data and demands payment', 'Speeds up a device', 'Updates software'], 'Offline backups reduce its impact.'),
    QuizQuestion('Malware that disguises itself as a useful program is a:', ['Trojan', 'Patch', 'Proxy'], 'The user installs it believing it is safe.'),
    QuizQuestion('A DDoS attack mainly tries to:', ['Overwhelm a service so it becomes unavailable', 'Guess one password', 'Back up a server'], 'Many sources send traffic at the same time.'),
  ],
};