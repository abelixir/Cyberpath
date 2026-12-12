import 'quiz_questions.dart';

const socAnalystQuizQuestions = <String, List<QuizQuestion>>{
  'soc_role_and_tiers': [
    QuizQuestion(
      'What is the primary mission of a SOC?',
      [
        'Monitor and respond to security incidents',
        'Develop all company software',
        'Design office networks',
      ],
      'A SOC focuses on security monitoring and incident response.',
    ),
    QuizQuestion('A tier 1 analyst mainly:', [
      'Triages and validates alerts',
      'Approves company budgets',
      'Repairs all laptops',
    ], 'Tier 1 analysts perform initial alert triage.'),
    QuizQuestion(
      'Escalation moves an alert to:',
      [
        'An analyst with more context or authority',
        'The end of a queue only',
        'An external marketing team',
      ],
      'Escalation provides additional expertise or authority.',
    ),
    QuizQuestion(
      'A SOC shift handoff should include:',
      [
        'Open cases and current priorities',
        'Personal social media posts',
        'Unrelated hardware receipts',
      ],
      'A handoff keeps investigations and priorities continuous.',
    ),
  ],
  'soc_logs_and_events': [
    QuizQuestion('An event log is:', [
      'A record of a system or security event',
      'A list of network cables',
      'A password database',
    ], 'Logs provide evidence about observed activity.'),
    QuizQuestion(
      'A useful log correlation key is:',
      ['Timestamp', 'Font size', 'Screen wallpaper'],
      'Time helps associate activity across sources.',
    ),
    QuizQuestion(
      'Host logs are especially useful for:',
      [
        'Activity on a specific system',
        'Employee salaries',
        'Desk assignments',
      ],
      'Host logs show events from one endpoint.',
    ),
    QuizQuestion(
      'Log timestamps should be:',
      ['Consistent and synchronized', 'Random', 'Deleted after each alert'],
      'Consistent time keeps correlated events accurate.',
    ),
  ],
  'soc_network_monitoring_basics': [
    QuizQuestion(
      'NetFlow-style data primarily shows:',
      [
        'Network communication metadata',
        'A document’s fonts',
        'A password in clear text',
      ],
      'Flow data summarizes who communicated and how much.',
    ),
    QuizQuestion('Packet data provides:', [
      'Detailed network protocol contents',
      'Only employee names',
      'A hardware serial inventory',
    ], 'Packets contain detailed network traffic data.'),
    QuizQuestion(
      'A sudden outbound data spike may indicate:',
      [
        'Possible suspicious transfer',
        'A normal video refresh',
        'A monitor calibration',
      ],
      'Large outbound transfers warrant investigation.',
    ),
    QuizQuestion(
      'Network monitoring helps identify:',
      [
        'Connections and communication patterns',
        'Paper inventory',
        'Keyboard layout preferences',
      ],
      'Network telemetry reveals traffic patterns.',
    ),
  ],
  'soc_siem_fundamentals': [
    QuizQuestion('A SIEM mainly:', [
      'Collects and analyzes security data',
      'Mounts network cables',
      'Backs up office furniture',
    ], 'A SIEM centralizes and searches security telemetry.'),
    QuizQuestion(
      'Normalization makes data:',
      [
        'Consistent across sources',
        'Encrypted with every key',
        'Hidden from analysts',
      ],
      'Normalization maps different logs into usable fields.',
    ),
    QuizQuestion(
      'A SIEM detection rule commonly uses:',
      ['A query and alert conditions', 'A desk schedule', 'A printer queue'],
      'Rules match event patterns and create alerts.',
    ),
    QuizQuestion('A SIEM dashboard is used to:', [
      'Visualize security activity',
      'Change application colours',
      'Order replacement cables',
    ], 'Dashboards summarize trends and findings.'),
  ],
  'soc_alert_triage': [
    QuizQuestion('Alert triage determines:', [
      'Whether an alert is valid and what to do',
      'The office layout',
      'A vendor’s price',
    ], 'Triage validates and prioritizes the alert.'),
    QuizQuestion(
      'The first triage step is usually:',
      [
        'Review the alert context',
        'Delete the alert',
        'Power off every system',
      ],
      'Context determines relevance and possible impact.',
    ),
    QuizQuestion(
      'A false positive is:',
      [
        'A benign event incorrectly alerting',
        'A confirmed malicious event',
        'An unavailable log',
      ],
      'It is an alert that does not represent the suspected threat.',
    ),
    QuizQuestion('Triage notes should:', [
      'Record evidence and disposition',
      'Use only guesses',
      'Include unrelated chats',
    ], 'Clear notes make the case reproducible.'),
  ],
  'soc_threat_intelligence': [
    QuizQuestion(
      'A threat indicator may be:',
      [
        'A malicious IP address or hash',
        'A building number',
        'A keyboard shortcut',
      ],
      'Indicators are observables linked to threats.',
    ),
    QuizQuestion(
      'Threat intelligence provides:',
      [
        'Context for adversary activity',
        'Only a user password',
        'A guaranteed detection',
      ],
      'It adds actor, motive, confidence and observed behavior.',
    ),
    QuizQuestion(
      'Before blocking an indicator, an analyst should:',
      [
        'Check context and confidence',
        'Ignore the source',
        'Block the entire internet',
      ],
      'False positives and relevance matter.',
    ),
    QuizQuestion(
      'A malware hash is useful for:',
      [
        'Identifying a specific file sample',
        'Changing display resolution',
        'Routing web traffic',
      ],
      'Hashes identify file samples consistently.',
    ),
  ],
  'soc_mitre_attack': [
    QuizQuestion(
      'MITRE ATT&CK organizes adversary behavior by:',
      ['Tactics and techniques', 'Office departments', 'Network cable types'],
      'ATT&CK uses tactics and techniques.',
    ),
    QuizQuestion('A tactic answers:', [
      'What an adversary is trying to achieve',
      'The serial number of a switch',
      'A browser theme',
    ], 'Tactics represent adversary goals.'),
    QuizQuestion('A technique describes:', [
      'How an adversary performs a goal',
      'The cost of a license',
      'A help desk policy',
    ], 'Techniques describe adversary methods.'),
    QuizQuestion('ATT&CK can help analysts:', [
      'Find detection gaps',
      'Disable all alerts',
      'Reset every password',
    ], 'Mapping detections exposes coverage gaps.'),
  ],
  'soc_incident_response': [
    QuizQuestion(
      'The incident response preparation phase:',
      [
        'Builds plans and capabilities before an incident',
        'Deletes all evidence',
        'Starts after every system is rebuilt',
      ],
      'Preparation improves readiness.',
    ),
    QuizQuestion('Containment aims to:', [
      'Limit further incident impact',
      'Publish every finding immediately',
      'Erase affected systems',
    ], 'Containment restricts malicious activity.'),
    QuizQuestion('Evidence should be:', [
      'Preserved with careful handling',
      'Shared with every person',
      'Modified to improve it',
    ], 'Proper preservation maintains reliability.'),
    QuizQuestion('Recovery returns systems to:', [
      'A verified operational state',
      'An unknown state',
      'A state with active malware',
    ], 'Recovery uses validation and monitoring.'),
  ],
  'soc_phishing_investigation': [
    QuizQuestion(
      'A phishing header analysis can reveal:',
      [
        'Origin and mail routing details',
        'A victim’s desktop wallpaper',
        'A network cable length',
      ],
      'Headers show sending and routing context.',
    ),
    QuizQuestion(
      'An attachment should be analyzed:',
      [
        'In an isolated authorized environment',
        'Directly on a production workstation',
        'By forwarding it to everyone',
      ],
      'Isolation limits risk during analysis.',
    ),
    QuizQuestion(
      'Finding affected recipients helps determine:',
      [
        'The scope of the campaign',
        'The screen brightness',
        'The color of a link',
      ],
      'Recipient searches reveal related impact.',
    ),
    QuizQuestion(
      'A suspicious link should be checked:',
      [
        'Without clicking by using inspection tools',
        'By opening it on every device',
        'By sharing it publicly',
      ],
      'Safe inspection avoids accidental execution.',
    ),
  ],
  'soc_reporting_escalation': [
    QuizQuestion(
      'An incident report should include:',
      ['Evidence, impact and actions', 'Only a tool list', 'Unverified rumors'],
      'Clear findings support decisions and response.',
    ),
    QuizQuestion(
      'Escalation should be based on:',
      [
        'Severity and required expertise',
        'Alphabetical staff names',
        'The desk location',
      ],
      'Severity and ownership guide escalation.',
    ),
    QuizQuestion(
      'An executive summary should:',
      [
        'Explain risk in plain language',
        'Include only raw queries',
        'Name every browser tab',
      ],
      'Decision makers need concise risk context.',
    ),
    QuizQuestion('A timeline helps:', [
      'Show investigation and incident events in order',
      'Hide evidence gaps',
      'Replace source logs',
    ], 'Timelines clarify what happened and when.'),
  ],
};
