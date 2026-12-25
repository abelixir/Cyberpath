import 'quiz_questions.dart';

const socAnalystQuizQuestions = <String, List<QuizQuestion>>{
  'soc_role_and_tiers': [
    QuizQuestion(
      'What is the primary mission of a SOC?',
      [
        'Monitor and respond to security incidents',
        'Develop software security requirements',
        'Configure security monitoring tools',
      ],
      'A SOC focuses on security monitoring and incident response.',
      correctAnswer: 'Monitor and respond to security incidents',
    ),
    QuizQuestion(
      'A tier 1 analyst mainly:',
      [
        'Triages and validates alerts',
        'Manages executive accounts',
        'Performs deep malware analysis',
      ],
      'Tier 1 analysts perform initial alert triage.',
      correctAnswer: 'Triages and validates alerts',
    ),
    QuizQuestion(
      'Escalation moves an alert to:',
      [
        'An analyst with more context or authority',
        'A closed alert archive',
        'A nontechnical project manager',
      ],
      'Escalation provides additional expertise or authority.',
      correctAnswer: 'An analyst with more context or authority',
    ),
    QuizQuestion(
      'A SOC shift handoff should include:',
      [
        'Open cases and current priorities',
        'Cases closed with no outstanding follow-up',
        'Unrelated operational notices with no security impact',
      ],
      'A handoff keeps investigations and priorities continuous.',
      correctAnswer: 'Open cases and current priorities',
    ),
  ],
  'soc_logs_and_events': [
    QuizQuestion(
      'An event log is:',
      [
        'A record of a system or security event',
        'A network topology diagram',
        'A list of security policies',
      ],
      'Logs provide evidence about observed activity.',
      correctAnswer: 'A record of a system or security event',
    ),
    QuizQuestion(
      'Before correlating events from different systems, which field should be normalized to a common standard?',
      ['Timestamp', 'Event description', 'Alert severity'],
      'Consistent time zones and formats help establish event order across sources.',
      correctAnswer: 'Timestamp',
    ),
    QuizQuestion(
      'Host logs are especially useful for:',
      [
        'Activity on a specific system',
        'Application source code',
        'Office badge records',
      ],
      'Host logs show events from one endpoint.',
      correctAnswer: 'Activity on a specific system',
    ),
    QuizQuestion(
      'Log timestamps should be:',
      [
        'Consistent and synchronized',
        'Randomly generated',
        'Changed after each alert',
      ],
      'Consistent time keeps correlated events accurate.',
      correctAnswer: 'Consistent and synchronized',
    ),
  ],
  'soc_network_monitoring_basics': [
    QuizQuestion(
      'NetFlow-style data primarily shows:',
      [
        'Network communication metadata',
        'Application source code',
        'Password policy documents',
      ],
      'Flow data summarizes who communicated and how much.',
      correctAnswer: 'Network communication metadata',
    ),
    QuizQuestion(
      'Packet data provides:',
      [
        'Detailed network protocol contents',
        'Application code text',
        'User account passwords',
      ],
      'Packets contain detailed network traffic data.',
      correctAnswer: 'Detailed network protocol contents',
    ),
    QuizQuestion(
      'A sudden outbound data spike may indicate:',
      [
        'Possible suspicious transfer',
        'A routine software update',
        'A scheduled backup',
      ],
      'A volume change is a lead, not proof; compare it with the host, user, destination, and expected workload.',
      correctAnswer: 'Possible suspicious transfer',
    ),
    QuizQuestion(
      'Network monitoring helps identify:',
      [
        'Connections and communication patterns',
        'Application update records',
        'Employee attendance patterns',
      ],
      'Network telemetry reveals traffic patterns.',
      correctAnswer: 'Connections and communication patterns',
    ),
  ],
  'soc_siem_fundamentals': [
    QuizQuestion(
      'A SIEM mainly:',
      [
        'Collects and analyzes security data',
        'Performs network packet routing',
        'Generates software backups',
      ],
      'A SIEM centralizes and searches security telemetry.',
      correctAnswer: 'Collects and analyzes security data',
    ),
    QuizQuestion(
      'Normalization makes data:',
      [
        'Consistent across sources',
        'Encrypted in each source format',
        'Separated from alert rules',
      ],
      'Normalization maps different logs into usable fields.',
      correctAnswer: 'Consistent across sources',
    ),
    QuizQuestion(
      'A SIEM detection rule commonly uses:',
      [
        'A query and alert conditions',
        'A user roster',
        'A software license list',
      ],
      'Rules match event patterns and create alerts.',
      correctAnswer: 'A query and alert conditions',
    ),
    QuizQuestion(
      'A SIEM dashboard is used to:',
      [
        'Visualize security activity',
        'Change application themes',
        'Display asset warranty records',
      ],
      'Dashboards summarize trends and findings.',
      correctAnswer: 'Visualize security activity',
    ),
  ],
  'soc_alert_triage': [
    QuizQuestion(
      'Alert triage determines:',
      [
        'Whether an alert is valid and what to do',
        'The severity of an asset risk',
        'A vendor’s contract status',
      ],
      'Triage validates and prioritizes the alert.',
      correctAnswer: 'Whether an alert is valid and what to do',
    ),
    QuizQuestion(
      'The first triage step is usually:',
      [
        'Review the alert context',
        'Archive the alert',
        'Block all network traffic',
      ],
      'Context determines relevance and possible impact.',
      correctAnswer: 'Review the alert context',
    ),
    QuizQuestion(
      'A false positive is:',
      [
        'A benign event incorrectly alerting',
        'A confirmed malicious event',
        'An incomplete query result',
      ],
      'It is an alert that does not represent the suspected threat.',
      correctAnswer: 'A benign event incorrectly alerting',
    ),
    QuizQuestion(
      'Triage notes should:',
      [
        'Record evidence and disposition',
        'Use unverified claims',
        'Include unrelated messages',
      ],
      'Clear notes make the case reproducible.',
      correctAnswer: 'Record evidence and disposition',
    ),
  ],
  'soc_threat_intelligence': [
    QuizQuestion(
      'A threat indicator may be:',
      [
        'A malicious IP address or hash',
        'A scheduled backup job',
        'An employee badge number',
      ],
      'Indicators are observables linked to threats.',
      correctAnswer: 'A malicious IP address or hash',
    ),
    QuizQuestion(
      'Threat intelligence provides:',
      [
        'Context for adversary activity',
        'A single unverified malware alert',
        'A user’s local browser history',
      ],
      'It adds actor, motive, confidence and observed behavior.',
      correctAnswer: 'Context for adversary activity',
    ),
    QuizQuestion(
      'Before blocking an indicator, an analyst should:',
      [
        'Check context and confidence',
        'Ignore the confidence score',
        'Block all outbound traffic',
      ],
      'False positives and relevance matter.',
      correctAnswer: 'Check context and confidence',
    ),
    QuizQuestion(
      'A malware hash is useful for:',
      [
        'Identifying a specific file sample',
        'Running a vulnerability scan',
        'Mapping a network route',
      ],
      'Hashes identify file samples consistently.',
      correctAnswer: 'Identifying a specific file sample',
    ),
  ],
  'soc_mitre_attack': [
    QuizQuestion(
      'MITRE ATT&CK organizes adversary behavior by:',
      ['Tactics and techniques', 'Users and groups', 'Protocols and ports'],
      'ATT&CK uses tactics and techniques.',
      correctAnswer: 'Tactics and techniques',
    ),
    QuizQuestion(
      'A tactic answers:',
      [
        'What an adversary is trying to achieve',
        'The name of a network host',
        'A browser extension setting',
      ],
      'Tactics represent adversary goals.',
      correctAnswer: 'What an adversary is trying to achieve',
    ),
    QuizQuestion(
      'A technique describes:',
      [
        'How an adversary performs a goal',
        'The size of an audit log',
        'A technical support process',
      ],
      'Techniques describe adversary methods.',
      correctAnswer: 'How an adversary performs a goal',
    ),
    QuizQuestion(
      'ATT&CK can help analysts:',
      [
        'Find detection gaps',
        'Disable duplicate detections',
        'Rank software vulnerabilities',
      ],
      'Mapping detections exposes coverage gaps.',
      correctAnswer: 'Find detection gaps',
    ),
  ],
  'soc_incident_response': [
    QuizQuestion(
      'The incident response preparation phase:',
      [
        'Builds plans and capabilities before an incident',
        'Begins only after a security incident is confirmed',
        'Focuses on restoring systems after containment',
      ],
      'Preparation improves readiness.',
      correctAnswer: 'Builds plans and capabilities before an incident',
    ),
    QuizQuestion(
      'Containment aims to:',
      [
        'Limit further incident impact',
        'Publish every finding publicly',
        'Reinstall affected systems',
      ],
      'Containment restricts malicious activity.',
      correctAnswer: 'Limit further incident impact',
    ),
    QuizQuestion(
      'Evidence should be:',
      [
        'Preserved with careful handling',
        'Collected without recording its source or handler',
        'Modified to remove unrelated context before preservation',
      ],
      'Proper preservation maintains reliability.',
      correctAnswer: 'Preserved with careful handling',
    ),
    QuizQuestion(
      'Recovery returns systems to:',
      [
        'A verified operational state',
        'An unchanged preincident state',
        'A state with unverified patches',
      ],
      'Recovery uses validation and monitoring.',
      correctAnswer: 'A verified operational state',
    ),
  ],
  'soc_phishing_investigation': [
    QuizQuestion(
      'A phishing header analysis can reveal:',
      [
        'Origin and mail routing details',
        'A user’s browser bookmarks',
        'A network route table',
      ],
      'Headers show sending and routing context.',
      correctAnswer: 'Origin and mail routing details',
    ),
    QuizQuestion(
      'An attachment should be analyzed:',
      [
        'In an isolated authorized environment',
        'Directly on a production workstation',
        'By uploading it to social media',
      ],
      'Isolation limits risk during analysis.',
      correctAnswer: 'In an isolated authorized environment',
    ),
    QuizQuestion(
      'Finding affected recipients helps determine:',
      [
        'The scope of the campaign',
        'The message display format',
        'The mailbox storage size',
      ],
      'Recipient searches reveal related impact.',
      correctAnswer: 'The scope of the campaign',
    ),
    QuizQuestion(
      'A suspicious link should be checked:',
      [
        'Without clicking by using inspection tools',
        'By opening it on every device',
        'By posting it in a public forum',
      ],
      'Safe inspection avoids accidental execution.',
      correctAnswer: 'Without clicking by using inspection tools',
    ),
  ],
  'soc_reporting_escalation': [
    QuizQuestion(
      'An incident report should include:',
      [
        'Evidence, impact and actions',
        'Only a tool list',
        'Unverified hypotheses',
      ],
      'Clear findings support decisions and response.',
      correctAnswer: 'Evidence, impact and actions',
    ),
    QuizQuestion(
      'Escalation should be based on:',
      [
        'Severity and required expertise',
        'Alphabetical incident categories',
        'The analyst’s physical location',
      ],
      'Severity and ownership guide escalation.',
      correctAnswer: 'Severity and required expertise',
    ),
    QuizQuestion(
      'An executive summary should:',
      [
        'Explain risk in plain language',
        'Include only raw queries',
        'Name every browser tab',
      ],
      'Decision makers need concise risk context.',
      correctAnswer: 'Explain risk in plain language',
    ),
    QuizQuestion(
      'A timeline helps:',
      [
        'Show investigation and incident events in order',
        'Estimate the impact of events over time',
        'Replace original evidence with analyst conclusions',
      ],
      'A timeline orders observed events and can help assess impact; it complements rather than replaces source evidence.',
      correctAnswer: 'Show investigation and incident events in order',
    ),
  ],
};
