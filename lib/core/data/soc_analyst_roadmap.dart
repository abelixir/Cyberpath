import 'cybersecurity_fundamentals_roadmap.dart';

const socAnalystRoadmap = CareerRoadmap(
  id: 'soc_analyst',
  title: 'SOC Analyst / Blue Team',
  description:
      'Develop practical skills for monitoring alerts, investigating security events, and supporting incident response.',
  stages: [
    RoadmapStage(
      id: 'soc_foundations',
      title: 'SOC Operations Foundations',
      description:
          'Learn analyst responsibilities and the host and network telemetry used to establish investigation context.',
      topics: [
        RoadmapTopic(
          id: 'soc_role_and_tiers',
          title: 'SOC Role and Tiers',
          description:
              'Understand the SOC mission and how analyst responsibilities are organized across tiers.',
          difficulty: 'Beginner',
          objectives: [
            'Describe the SOC mission and distinguish monitoring from incident response',
            'Compare tier 1 and tier 2 responsibilities for a sample alert',
            'Identify when an alert requires escalation and what context to include',
            'Prepare a shift handoff with case status, evidence, owner, and next action',
          ],
        ),
        RoadmapTopic(
          id: 'soc_logs_and_events',
          title: 'SOC Logs and Events',
          description:
              'Learn how to read common security logs and turn events into useful evidence.',
          difficulty: 'Beginner',
          objectives: [
            'Identify the source, timestamp, host, user, action, and outcome in a sample event',
            'Normalize timestamps before comparing events from two log sources',
            'Correlate related events by host, account, and time window',
            'Separate observed facts from conclusions in an investigation note',
          ],
          prerequisites: ['soc_role_and_tiers'],
        ),
        RoadmapTopic(
          id: 'soc_network_monitoring_basics',
          title: 'Network Monitoring Basics',
          description:
              'Use network telemetry to understand traffic, hosts, and suspicious communication.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish flow metadata from packet-level evidence and state each limitation',
            'Summarize a connection using source, destination, protocol, port, and volume',
            'Compare a sample connection with its expected business context',
            'Record evidence that supports further review without treating an anomaly as proof',
          ],
          prerequisites: ['soc_role_and_tiers'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'soc_detection_analysis',
      title: 'Detection and Alert Analysis',
      description:
          'Use SIEM data and contextual intelligence to validate alerts and document detection coverage.',
      topics: [
        RoadmapTopic(
          id: 'soc_siem_fundamentals',
          title: 'SIEM Fundamentals',
          description:
              'Learn how a SIEM collects, normalizes, and searches security data.',
          difficulty: 'Intermediate',
          objectives: [
            'Describe collection, parsing, normalization, search, and alerting in a SIEM pipeline',
            'Write a basic query against sample logs to filter by time, host, or event type',
            'Identify fields needed to investigate an authentication or endpoint alert',
            'Explain how missing or inconsistent telemetry can weaken a detection',
          ],
          prerequisites: [
            'soc_logs_and_events',
            'soc_network_monitoring_basics',
          ],
        ),
        RoadmapTopic(
          id: 'soc_alert_triage',
          title: 'Alert Triage',
          description:
              'Apply a repeatable process to validate, prioritize, and disposition alerts.',
          difficulty: 'Intermediate',
          objectives: [
            'Validate an alert against its source event and related host or account context',
            'Assign a priority using stated severity, asset impact, and confidence',
            'Classify a sample alert as confirmed, benign, or requiring more evidence',
            'Document the evidence, disposition, and next action for another analyst',
          ],
          prerequisites: ['soc_siem_fundamentals'],
        ),
        RoadmapTopic(
          id: 'soc_threat_intelligence',
          title: 'Threat Intelligence',
          description:
              'Use structured indicators and intelligence context to support investigations.',
          difficulty: 'Intermediate',
          objectives: [
            'Distinguish an observable indicator from intelligence that explains its context',
            'Assess an indicator source for provenance, age, confidence, and relevance',
            'Enrich a sample indicator using a reputable platform without submitting sensitive data',
            'Explain why an indicator alone is insufficient to confirm malicious activity',
          ],
          prerequisites: ['soc_alert_triage'],
        ),
        RoadmapTopic(
          id: 'soc_mitre_attack',
          title: 'MITRE ATT&CK',
          description:
              'Map adversary behavior to ATT&CK techniques for detection and reporting.',
          difficulty: 'Intermediate',
          objectives: [
            'Differentiate ATT&CK tactics, techniques, and sub-techniques',
            'Map a documented behavior to a technique and cite the supporting evidence',
            'Use a coverage matrix to identify a detection gap for a relevant technique',
            'Explain why ATT&CK mappings describe behavior rather than prove attribution',
          ],
          prerequisites: ['soc_alert_triage'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'soc_incident_response',
      title: 'Incident Investigation and Communication',
      description:
          'Preserve evidence, determine incident scope, and communicate defensible findings for response.',
      topics: [
        RoadmapTopic(
          id: 'soc_incident_response',
          title: 'Incident Response',
          description:
              'Follow the incident response lifecycle while preserving evidence and scope.',
          difficulty: 'Intermediate',
          objectives: [
            'Describe preparation, detection, containment, eradication, recovery, and lessons learned',
            'Build an incident timeline from timestamped sample evidence',
            'Select evidence to preserve and record its source, collector, and handling',
            'Recommend a proportionate containment action and identify required approval',
          ],
          prerequisites: ['soc_alert_triage', 'soc_mitre_attack'],
        ),
        RoadmapTopic(
          id: 'soc_phishing_investigation',
          title: 'Phishing Investigation',
          description:
              'Analyze suspected phishing messages and determine their scope and impact.',
          difficulty: 'Intermediate',
          objectives: [
            'Inspect sender and routing details in a message header without opening suspicious content',
            'Record visible URL and attachment indicators using safe inspection procedures',
            'Search a provided mail dataset for related recipients or message identifiers',
            'Summarize campaign scope and recommend user notification or containment steps',
          ],
          prerequisites: ['soc_incident_response'],
        ),
        RoadmapTopic(
          id: 'soc_reporting_escalation',
          title: 'Reporting and Escalation',
          description:
              'Write concise incident reports and escalate findings using clear evidence.',
          difficulty: 'Intermediate',
          objectives: [
            'Write an incident summary with scope, timeline, impact, and response actions',
            'Separate verified evidence, assumptions, and unresolved questions',
            'Choose an escalation owner and priority from a stated severity matrix',
            'Present technical findings in plain language for a decision-maker',
          ],
          prerequisites: ['soc_phishing_investigation'],
        ),
      ],
    ),
  ],
);
