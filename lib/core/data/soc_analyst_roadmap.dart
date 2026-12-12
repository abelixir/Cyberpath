import 'cybersecurity_fundamentals_roadmap.dart';

const socAnalystRoadmap = CareerRoadmap(
  id: 'soc_analyst',
  title: 'SOC Analyst / Blue Team',
  description:
      'Develop practical skills for monitoring alerts, investigating security events, and supporting incident response.',
  stages: [
    RoadmapStage(
      id: 'soc_foundations',
      title: 'SOC Foundations',
      description:
          'Learn the SOC role, how security data is collected, and how to observe network activity.',
      topics: [
        RoadmapTopic(
          id: 'soc_role_and_tiers',
          title: 'SOC Role and Tiers',
          description:
              'Understand the SOC mission and how analyst responsibilities are organized across tiers.',
          difficulty: 'Beginner',
          objectives: [
            'Describe the purpose of a SOC',
            'Compare SOC analyst tiers',
            'Explain escalation responsibilities',
          ],
        ),
        RoadmapTopic(
          id: 'soc_logs_and_events',
          title: 'SOC Logs and Events',
          description:
              'Learn how to read common security logs and turn events into useful evidence.',
          difficulty: 'Beginner',
          objectives: [
            'Identify common log sources',
            'Explain fields in security events',
            'Correlate events by host and time',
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
            'Describe flow and packet telemetry',
            'Identify normal network connections',
            'Recognize suspicious network behavior',
          ],
          prerequisites: ['soc_role_and_tiers'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'soc_detection_analysis',
      title: 'Detection and Analysis',
      description:
          'Study SIEM detection, alert triage, threat intelligence, and adversary behavior.',
      topics: [
        RoadmapTopic(
          id: 'soc_siem_fundamentals',
          title: 'SIEM Fundamentals',
          description:
              'Learn how a SIEM collects, normalizes, and searches security data.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain the SIEM data pipeline',
            'Search events using queries',
            'Recognize useful detection fields',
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
            'Determine alert severity',
            'Gather relevant context',
            'Document triage decisions',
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
            'Distinguish indicators and intelligence',
            'Use a threat intelligence platform',
            'Judge source reliability',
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
            'Navigate tactics and techniques',
            'Map observations to ATT&CK',
            'Use ATT&CK to find detection gaps',
          ],
          prerequisites: ['soc_alert_triage'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'soc_incident_response',
      title: 'Incident Response',
      description:
          'Investigate incidents, analyze phishing, and communicate findings clearly.',
      topics: [
        RoadmapTopic(
          id: 'soc_incident_response',
          title: 'Incident Response',
          description:
              'Follow the incident response lifecycle while preserving evidence and scope.',
          difficulty: 'Intermediate',
          objectives: [
            'Describe incident response phases',
            'Preserve relevant evidence',
            'Coordinate containment actions',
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
            'Inspect message headers safely',
            'Analyze links and attachments',
            'Search for related activity',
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
            'Structure an investigation summary',
            'Record evidence and uncertainty',
            'Escalate with an appropriate priority',
          ],
          prerequisites: ['soc_phishing_investigation'],
        ),
      ],
    ),
  ],
);
