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
    ),
    QuizQuestion('A tier 1 analyst mainly:', [
      'Triages and validates alerts',
      'Manages executive accounts',
      'Performs deep malware analysis',
    ], 'Tier 1 analysts perform initial alert triage.'),
    QuizQuestion(
      'Escalation moves an alert to:',
      [
        'An analyst with more context or authority',
        'A closed alert archive',
        'A nontechnical project manager',import 'quiz_questions.dart';

const socAnalystQuizQuestions = <String, List<QuizQuestion>>{
  'soc_role_and_tiers': [
    QuizQuestion('What is the primary mission of a SOC?', ['Monitor and respond to security incidents', 'Develop software security requirements', 'Configure security monitoring tools'], 'A SOC focuses on security monitoring and incident response.'),
    QuizQuestion('A tier 1 analyst mainly:', ['Triages and validates alerts', 'Manages executive accounts', 'Performs deep malware analysis'], 'Tier 1 analysts perform initial alert triage.'),
    QuizQuestion('Escalation moves an alert to:', ['An analyst with more context or authority', 'A closed alert archive', 'A nontechnical project manager'], 'Escalation provides additional expertise or authority.'),
    QuizQuestion('A SOC shift handoff should include:', ['Open cases and current priorities', 'Personal social media activity', 'Unrelated application release notes'], 'A handoff keeps investigations and priorities continuous.'),
  ],
  'soc_logs_and_events': [
    QuizQuestion('An event log is:', ['A record of a system or security event', 'A network topology diagram', 'A list of security policies'], 'Logs provide evidence about observed activity.'),
    QuizQuestion('A useful log correlation key is:', ['Timestamp', 'User account name', 'Window position'], 'Time helps associate activity across sources.'),
    QuizQuestion('Host logs are especially useful for:', ['Activity on a specific system', 'Application source code', 'Office badge records'], 'Host logs show events from one endpoint.'),
    QuizQuestion('Log timestamps should be:', ['Consistent and synchronized', 'Randomly generated', 'Changed after each alert'], 'Consistent time keeps correlated events accurate.'),
  ],
  'soc_network_monitoring_basics': [
    QuizQuestion('NetFlow-style data primarily shows:', ['Network communication metadata', 'Application source code', 'Password policy documents'], 'Flow data summarizes who communicated and how much.'),
    QuizQuestion('Packet data provides:', ['Detailed network protocol contents', 'Application code text', 'User account passwords'], 'Packets contain detailed network traffic data.'),
    QuizQuestion('A sudden outbound data spike may indicate:', ['Possible suspicious transfer', 'A routine software update', 'A scheduled backup'], 'Large outbound transfers warrant investigation.'),
    QuizQuestion('Network monitoring helps identify:', ['Connections and communication patterns', 'Application update records', 'Employee attendance patterns'], 'Network telemetry reveals traffic patterns.'),
  ],
  'soc_siem_fundamentals': [
    QuizQuestion('A SIEM mainly:', ['Collects and analyzes security data', 'Performs network packet routing', 'Generates software backups'], 'A SIEM centralizes and searches security telemetry.'),
    QuizQuestion('Normalization makes data:', ['Consistent across sources', 'Encrypted in each source format', 'Separated from alert rules'], 'Normalization maps different logs into usable fields.'),
    QuizQuestion('A SIEM detection rule commonly uses:', ['A query and alert conditions', 'A user roster', 'A software license list'], 'Rules match event patterns and create alerts.'),
    QuizQuestion('A SIEM dashboard is used to:', ['Visualize security activity', 'Change application themes', 'Display asset warranty records'], 'Dashboards summarize trends and findings.'),
  ],
  'soc_alert_triage': [
    QuizQuestion('Alert triage determines:', ['Whether an alert is valid and what to do', 'The severity of an asset risk', 'A vendor’s contract status'], 'Triage validates and prioritizes the alert.'),
    QuizQuestion('The first triage step is usually:', ['Review the alert context', 'Archive the alert', 'Block all network traffic'], 'Context determines relevance and possible impact.'),
    QuizQuestion('A false positive is:', ['A benign event incorrectly alerting', 'A confirmed malicious event', 'An incomplete query result'], 'It is an alert that does not represent the suspected threat.'),
    QuizQuestion('Triage notes should:', ['Record evidence and disposition', 'Use unverified claims', 'Include unrelated messages'], 'Clear notes make the case reproducible.'),
  ],
  'soc_threat_intelligence': [
    QuizQuestion('A threat indicator may be:', ['A malicious IP address or hash', 'A scheduled backup job', 'An employee badge number'], 'Indicators are observables linked to threats.'),
    QuizQuestion('Threat intelligence provides:', ['Context for adversary activity', 'A single unverified malware alert', 'A user’s local browser history'], 'It adds actor, motive, confidence and observed behavior.'),
    QuizQuestion('Before blocking an indicator, an analyst should:', ['Check context and confidence', 'Ignore the confidence score', 'Block all outbound traffic'], 'False positives and relevance matter.'),
    QuizQuestion('A malware hash is useful for:', ['Identifying a specific file sample', 'Running a vulnerability scan', 'Mapping a network route'], 'Hashes identify file samples consistently.'),
  ],
  'soc_mitre_attack': [
    QuizQuestion('MITRE ATT&CK organizes adversary behavior by:', ['Tactics and techniques', 'Users and groups', 'Protocols and ports'], 'ATT&CK uses tactics and techniques.'),
    QuizQuestion('A tactic answers:', ['What an adversary is trying to achieve', 'The name of a network host', 'A browser extension setting'], 'Tactics represent adversary goals.'),
    QuizQuestion('A technique describes:', ['How an adversary performs a goal', 'The size of an audit log', 'A technical support process'], 'Techniques describe adversary methods.'),
    QuizQuestion('ATT&CK can help analysts:', ['Find detection gaps', 'Disable duplicate detections', 'Rank software vulnerabilities'], 'Mapping detections exposes coverage gaps.'),
  ],
  'soc_incident_response': [
    QuizQuestion('The incident response preparation phase:', ['Builds plans and capabilities before an incident', 'Deletes all evidence', 'Starts after every system is rebuilt'], 'Preparation improves readiness.'),
    QuizQuestion('Containment aims to:', ['Limit further incident impact', 'Publish every finding publicly', 'Reinstall affected systems'], 'Containment restricts malicious activity.'),
    QuizQuestion('Evidence should be:', ['Preserved with careful handling', 'Shared with no evidence log', 'Converted into an incident summary'], 'Proper preservation maintains reliability.'),
    QuizQuestion('Recovery returns systems to:', ['A verified operational state', 'An unchanged preincident state', 'A state with unverified patches'], 'Recovery uses validation and monitoring.'),
  ],
  'soc_phishing_investigation': [
    QuizQuestion('A phishing header analysis can reveal:', ['Origin and mail routing details', 'A user’s browser bookmarks', 'A network route table'], 'Headers show sending and routing context.'),
    QuizQuestion('An attachment should be analyzed:', ['In an isolated authorized environment', 'Directly on a production workstation', 'By uploading it to social media'], 'Isolation limits risk during analysis.'),
    QuizQuestion('Finding affected recipients helps determine:', ['The scope of the campaign', 'The message display format', 'The mailbox storage size'], 'Recipient searches reveal related impact.'),
    QuizQuestion('A suspicious link should be checked:', ['Without clicking by using inspection tools', 'By opening it on every device', 'By posting it in a public forum'], 'Safe inspection avoids accidental execution.'),
  ],
  'soc_reporting_escalation': [
    QuizQuestion('An incident report should include:', ['Evidence, impact and actions', 'Only a tool list', 'Unverified hypotheses'], 'Clear findings support decisions and response.'),
    QuizQuestion('Escalation should be based on:', ['Severity and required expertise', 'Alphabetical incident categories', 'The analyst’s physical location'], 'Severity and ownership guide escalation.'),
    QuizQuestion('An executive summary should:', ['Explain risk in plain language', 'Include only raw queries', 'Name every browser tab'], 'Decision makers need concise risk context.'),
    QuizQuestion('A timeline helps:', ['Show investigation and incident events in order', 'Hide unresolved evidence gaps from the incident report', 'Replace original evidence logs with a short summary'], 'Timelines clarify what happened and when.'),
  ],
};
      ],
      'Escalation provides additional expertise or authority.',
    ),
    QuizQuestion(
      'A SOC shift handoff should include:',
      [
        'Open cases and current priorities',
        'Personal social media activity',
        'Unrelated application release notes',
      ],
      'A handoff keeps investigations and priorities continuous.',
    ),
  ],
  'soc_logs_and_events': [
    QuizQuestion('An event log is:', [
      'A record of a system or security event',
      'A network topology diagram',
      'A list of security policies',
    ], 'Logs provide evidence about observed activity.'),
    QuizQuestion(
      'A useful log correlation key is:',
      ['Timestamp', 'User account name', 'Window position'],
      'Time helps associate activity across sources.',
    ),
    QuizQuestion(
      'Host logs are especially useful for:',
      [
        'Activity on a specific system',
        'Application source code',
        'Office badge records',
      ],
      'Host logs show events from one endpoint.',
    ),
    QuizQuestion(
      'Log timestamps should be:',
      [
        'Consistent and synchronized',
        'Randomly generated',
        'Changed after each alert',
      ],
      'Consistent time keeps correlated events accurate.',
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
    ),
    QuizQuestion('Packet data provides:', [
      'Detailed network protocol contents',
      'Application code text',
      'User account passwords',
    ], 'Packets contain detailed network traffic data.'),
    QuizQuestion(
      'A sudden outbound data spike may indicate:',
      [
        'Possible suspicious transfer',
        'A routine software update',
        'A scheduled backup',
      ],
      'Large outbound transfers warrant investigation.',
    ),
    QuizQuestion(
      'Network monitoring helps identify:',
      [
        'Connections and communication patterns',
        'Application update records',
        'Employee attendance patterns',
      ],
      'Network telemetry reveals traffic patterns.',
    ),
  ],
  'soc_siem_fundamentals': [
    QuizQuestion('A SIEM mainly:', [
      'Collects and analyzes security data',
      'Performs network packet routing',
      'Generates software backups',
    ], 'A SIEM centralizes and searches security telemetry.'),
    QuizQuestion(
      'Normalization makes data:',
      [
        'Consistent across sources',
        'Encrypted in each source format',
        'Separated from alert rules',
      ],
      'Normalization maps different logs into usable fields.',
    ),
    QuizQuestion(
      'A SIEM detection rule commonly uses:',
      [
        'A query and alert conditions',
        'A user roster',
        'A software license list',
      ],
      'Rules match event patterns and create alerts.',
    ),
    QuizQuestion('A SIEM dashboard is used to:', [
      'Visualize security activity',
      'Change application themes',
      'Display asset warranty records',
    ], 'Dashboards summarize trends and findings.'),
  ],
  'soc_alert_triage': [
    QuizQuestion('Alert triage determines:', [
      'Whether an alert is valid and what to do',
      'The severity of an asset risk',
      'A vendor’s contract status',
    ], 'Triage validates and prioritizes the alert.'),
    QuizQuestion(
      'The first triage step is usually:',
      [
        'Review the alert context',
        'Archive the alert',
        'Block all network traffic',
      ],
      'Context determines relevance and possible impact.',
    ),
    QuizQuestion(
      'A false positive is:',
      [
        'A benign event incorrectly alerting',
        'A confirmed malicious event',
        'An incomplete query result',
      ],
      'It is an alert that does not represent the suspected threat.',
    ),
    QuizQuestion('Triage notes should:', [
      'Record evidence and disposition',
      'Use unverified claims',
      'Include unrelated messages',
    ], 'Clear notes make the case reproducible.'),
  ],
  'soc_threat_intelligence': [
    QuizQuestion(
      'A threat indicator may be:',
      [
        'A malicious IP address or hash',
        'A domain registration record',
        'A known software vulnerability',
      ],
      'Indicators are observables linked to threats.',
    ),
    QuizQuestion(
      'Threat intelligence provides:',
      [
        'Context for adversary activity',
        'A single unverified malware alert',
        'A user’s local browser history',
      ],
      'It adds actor, motive, confidence and observed behavior.',
    ),
    QuizQuestion(
      'Before blocking an indicator, an analyst should:',
      [
        'Check context and confidence',
        'Ignore the confidence score',
        'Block all outbound traffic',
      ],
      'False positives and relevance matter.',
    ),
    QuizQuestion(
      'A malware hash is useful for:',
      [
        'Identifying a specific file sample',
        'Running a vulnerability scan',
        'Mapping a network route',
      ],
      'Hashes identify file samples consistently.',
    ),
  ],
  'soc_mitre_attack': [
    QuizQuestion(
      'MITRE ATT&CK organizes adversary behavior by:',
      ['Tactics and techniques', 'Users and groups', 'Protocols and ports'],
      'ATT&CK uses tactics and techniques.',
    ),
    QuizQuestion('A tactic answers:', [
      'What an adversary is trying to achieve',
      'The name of a network host',
      'A browser extension setting',
    ], 'Tactics represent adversary goals.'),
    QuizQuestion('A technique describes:', [
      'How an adversary performs a goal',
      'The size of an audit log',
      'A technical support process',
    ], 'Techniques describe adversary methods.'),
    QuizQuestion('ATT&CK can help analysts:', [
      'Find detection gaps',
      'Disable duplicate detections',
      'Rank software vulnerabilities',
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
      'Publish every finding publicly',
      'Reinstall affected systems',
    ], 'Containment restricts malicious activity.'),
    QuizQuestion('Evidence should be:', [
      'Preserved with careful handling',
      'Shared with no evidence log',
      'Converted into an incident summary',
    ], 'Proper preservation maintains reliability.'),
    QuizQuestion('Recovery returns systems to:', [
      'A verified operational state',
      'An unchanged preincident state',
      'A state with unverified patches',
    ], 'Recovery uses validation and monitoring.'),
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
    ),
    QuizQuestion(
      'An attachment should be analyzed:',
      [
        'In an isolated authorized environment',
        'Directly on a production workstation',
        'By uploading it to social media',
      ],
      'Isolation limits risk during analysis.',
    ),
    QuizQuestion(
      'Finding affected recipients helps determine:',
      [
        'The scope of the campaign',
        'The message display format',
        'The mailbox storage size',
      ],
      'Recipient searches reveal related impact.',
    ),
    QuizQuestion(
      'A suspicious link should be checked:',
      [
        'Without clicking by using inspection tools',
        'By opening it on every device',
        'By posting it in a public forum',
      ],
      'Safe inspection avoids accidental execution.',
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
    ),
    QuizQuestion(
      'Escalation should be based on:',
      [
        'Severity and required expertise',
        'Alphabetical incident categories',
        'The analyst’s physical location',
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
      'Hide unresolved evidence gaps from the incident report',
      'Replace original evidence logs with a short summary',
    ], 'Timelines clarify what happened and when.'),
  ],
};
