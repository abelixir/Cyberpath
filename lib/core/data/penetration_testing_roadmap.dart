import 'cybersecurity_fundamentals_roadmap.dart';

const penetrationTestingRoadmap = CareerRoadmap(
  id: 'penetration_testing',
  title: 'Penetration Testing',
  description:
      'Develop an ethical, methodical foundation for assessing systems and communicating security findings.',
  stages: [
    RoadmapStage(
      id: 'pentest_foundations',
      title: 'Foundations for Penetration Testing',
      description:
          'Build the technical basics and professional boundaries needed for authorized testing.',
      topics: [
        RoadmapTopic(
          id: 'pentest_intro',
          title: 'Intro to Pen Testing',
          description:
              'Understand the purpose, scope, ethics, and boundaries of a penetration test.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish penetration testing from vulnerability scanning',
            'Explain authorization, scope, and rules of engagement',
            'Describe common testing phases at a high level',
            'Recognize the importance of minimizing operational impact',
          ],
        ),
        RoadmapTopic(
          id: 'pentest_networking',
          title: 'Networking for Pentesters',
          description:
              'Review network fundamentals that support authorized security assessments.',
          difficulty: 'Beginner',
          objectives: [
            'Interpret an IP address, port, and protocol in a sample connection',
            'Explain how DNS and routing support a client-server exchange',
            'Describe how segmentation limits which systems are in scope',
            'Compare an observed service with its written assessment scope',
          ],
          prerequisites: ['pentest_intro'],
        ),
        RoadmapTopic(
          id: 'pentest_linux_fundamentals',
          title: 'Linux Fundamentals',
          description:
              'Build command-line and system-navigation skills in Linux environments.',
          difficulty: 'Beginner',
          objectives: [
            'Navigate the filesystem and manage files',
            'Use common commands to inspect system state',
            'Explain users, groups, and file permissions',
            'Describe processes and basic service management',
          ],
          prerequisites: ['pentest_intro'],
        ),
        RoadmapTopic(
          id: 'pentest_windows_fundamentals',
          title: 'Windows Fundamentals',
          description:
              'Learn basic Windows administration concepts relevant to security assessments.',
          difficulty: 'Beginner',
          objectives: [
            'Navigate Windows settings and management tools',
            'Explain local accounts, groups, and permissions',
            'Describe services, processes, and event logs',
            'Recognize basic Windows networking configuration',
          ],
          prerequisites: ['pentest_intro'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'pentest_web_network_technologies',
      title: 'Web and Network Technologies',
      description:
          'Understand common application, network-service, and data technologies.',
      topics: [
        RoadmapTopic(
          id: 'pentest_web_technologies',
          title: 'Web Technologies',
          description:
              'Learn how browsers, web servers, and applications exchange information.',
          difficulty: 'Beginner',
          objectives: [
            'Identify method, path, headers, and response status in a sample exchange',
            'Explain how cookies and sessions maintain application state',
            'Use browser developer tools to inspect a request to a practice application',
            'Distinguish client-side from server-side application responsibilities',
          ],
          prerequisites: ['pentest_networking'],
        ),
        RoadmapTopic(
          id: 'pentest_network_services',
          title: 'Network Services',
          description:
              'Recognize common network services and their security-relevant configurations.',
          difficulty: 'Beginner',
          objectives: [
            'Identify common infrastructure and file-sharing services',
            'Relate service ports to typical functions',
            'Explain how configuration affects service exposure',
            'Distinguish service identification from authorized testing',
          ],
          prerequisites: ['pentest_networking'],
        ),
        RoadmapTopic(
          id: 'pentest_databases',
          title: 'Databases',
          description:
              'Understand database concepts and how applications interact with stored data.',
          difficulty: 'Beginner',
          objectives: [
            'Compare relational and non-relational databases',
            'Describe tables, records, and basic query concepts',
            'Explain application-to-database communication',
            'Recognize the importance of least privilege and safe handling',
          ],
          prerequisites: ['pentest_web_technologies'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'pentest_security_assessment',
      title: 'Security Assessment Fundamentals',
      description:
          'Learn a controlled workflow for gathering information and assessing risk.',
      topics: [
        RoadmapTopic(
          id: 'pentest_information_gathering',
          title: 'Information Gathering',
          description:
              'Plan and perform scoped information gathering using approved sources.',
          difficulty: 'Beginner',
          objectives: [
            'Identify in-scope assets and assessment questions',
            'Compare passive and active information gathering',
            'Record sources, observations, and confidence',
            'Respect authorization and data-handling constraints',
          ],
          prerequisites: ['pentest_intro', 'pentest_web_technologies'],
        ),
        RoadmapTopic(
          id: 'pentest_network_scanning',
          title: 'Network Scanning',
          description:
              'Understand safe, authorized discovery and service-identification techniques.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain host discovery and port-state concepts',
            'Plan scanning around scope and operational limits',
            'Interpret basic service-identification results',
            'Validate findings before reporting them',
          ],
          prerequisites: ['pentest_networking', 'pentest_network_services'],
        ),
        RoadmapTopic(
          id: 'pentest_enumeration',
          title: 'Enumeration',
          description:
              'Organize detailed, scoped observations about identified systems and services.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain how enumeration extends initial discovery',
            'Collect relevant service and system metadata safely',
            'Correlate observations across in-scope assets',
            'Keep reproducible notes without collecting unnecessary data',
          ],
          prerequisites: ['pentest_network_scanning'],
        ),
        RoadmapTopic(
          id: 'pentest_vulnerability_assessment',
          title: 'Vulnerability Assessment',
          description:
              'Evaluate potential weaknesses and prioritize them using evidence and context.',
          difficulty: 'Intermediate',
          objectives: [
            'Distinguish a vulnerability from an observation or exposure',
            'Corroborate potential findings with reliable evidence',
            'Assess likelihood, impact, and environmental context',
            'Prioritize remediation without overstating certainty',
          ],
          prerequisites: ['pentest_enumeration', 'pentest_databases'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'pentest_professional_practice',
      title: 'Professional Penetration Testing',
      description:
          'Apply a repeatable methodology and communicate outcomes responsibly.',
      topics: [
        RoadmapTopic(
          id: 'pentest_methodology',
          title: 'Methodology',
          description:
              'Use a structured assessment process from planning through retesting.',
          difficulty: 'Intermediate',
          objectives: [
            'Translate scope and rules of engagement into a test plan',
            'Keep testing activities traceable to approved objectives',
            'Manage evidence and changes throughout an assessment',
            'Describe validation and retesting in the assessment lifecycle',
          ],
          prerequisites: ['pentest_vulnerability_assessment'],
        ),
        RoadmapTopic(
          id: 'pentest_reporting_documentation',
          title: 'Reporting and Documentation',
          description:
              'Create clear, evidence-based reports for technical and non-technical audiences.',
          difficulty: 'Intermediate',
          objectives: [
            'Write concise findings with impact and supporting evidence',
            'Provide practical, prioritized remediation guidance',
            'Summarize scope, limitations, and overall risk clearly',
            'Protect sensitive assessment data in reports and notes',
          ],
          prerequisites: ['pentest_methodology'],
        ),
      ],
    ),
  ],
);
