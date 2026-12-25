class RoadmapTopic {
  final String id;
  final String title;
  final String description;
  final String difficulty; // Beginner, Intermediate
  final List<String> objectives;
  final List<String> prerequisites;

  const RoadmapTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.objectives,
    this.prerequisites = const [],
  });
}

class RoadmapStage {
  final String id;
  final String title;
  final String description;
  final List<RoadmapTopic> topics;

  const RoadmapStage({
    required this.id,
    required this.title,
    required this.description,
    required this.topics,
  });
}

class CareerRoadmap {
  final String id;
  final String title;
  final String description;
  final List<RoadmapStage> stages;

  const CareerRoadmap({
    required this.id,
    required this.title,
    required this.description,
    required this.stages,
  });
}

const cybersecurityFundamentalsRoadmap = CareerRoadmap(
  id: 'cybersecurity_fund',
  title: 'Cybersecurity Fundamentals',
  description:
      'Build a practical foundation in security goals, common controls, everyday threats, and personal defense.',
  stages: [
    // ====================== STAGE 1 ======================
    RoadmapStage(
      id: 'intro_to_cybersecurity',
      title: 'Cybersecurity Foundations',
      description:
          'Understand what cybersecurity is, why it matters, and the main areas of the field.',
      topics: [
        RoadmapTopic(
          id: 'what_is_cybersecurity',
          title: 'What Is Cybersecurity?',
          description:
              'Learn the definition and importance of cybersecurity, and how it differs from information security.',
          difficulty: 'Beginner',
          objectives: [
            'Define cybersecurity as protecting systems and information from unauthorized access, disruption, or change',
            'Identify assets, threats, vulnerabilities, and controls in a simple scenario',
            'Differentiate cybersecurity from broader information security with one example of each',
            'Describe one likely impact of an incident on an individual and an organization',
            'Compare the responsibilities of two common cybersecurity roles',
          ],
        ),
        RoadmapTopic(
          id: 'cia_triad',
          title: 'CIA Triad',
          description:
              'Learn the three core principles of security: Confidentiality, Integrity and Availability.',
          difficulty: 'Beginner',
          objectives: [
            'Define confidentiality, integrity, and availability in your own words',
            'Match a data exposure, unauthorized change, and service outage to the affected principle',
            'Choose a control that supports each CIA principle in a stated scenario',
            'Explain how one incident can affect more than one CIA principle',
          ],
          prerequisites: ['what_is_cybersecurity'],
        ),
        RoadmapTopic(
          id: 'types_of_cybersecurity',
          title: 'Types of Cybersecurity',
          description:
              'Explore the main domains of cybersecurity such as network, application, cloud and endpoint security.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish network, application, endpoint, and cloud security by the assets they protect',
            'Match a firewall, secure code review, and device encryption to the relevant security domain',
            'Classify a sample control as preventive, detective, or corrective',
            'Explain why organizations use overlapping security domains and controls',
          ],
          prerequisites: ['what_is_cybersecurity'],
        ),
        RoadmapTopic(
          id: 'cybersecurity_threats',
          title: 'Cybersecurity Threats',
          description:
              'Learn the most common types of cyber threats that individuals and organizations face.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish malware, phishing, credential abuse, insider misuse, and denial of service',
            'Identify warning signs and likely impact in three short threat scenarios',
            'Match each scenario to one practical preventive or detective control',
            'Describe the safe reporting steps to take after a suspected incident',
          ],
          prerequisites: ['what_is_cybersecurity'],
        ),
      ],
    ),

    // ====================== STAGE 2 ======================
    RoadmapStage(
      id: 'security_principles',
      title: 'Security Controls and Risk',
      description:
          'Apply identity, cryptography, risk, and defensive technology concepts to common security decisions.',
      topics: [
        RoadmapTopic(
          id: 'authentication_authorization',
          title: 'Authentication and Authorization',
          description:
              'Understand how systems verify identity and control access to resources.',
          difficulty: 'Beginner',
          objectives: [
            'Differentiate identification, authentication, and authorization using a login example',
            'Classify a password, security key, and biometric as authentication factors',
            'Explain why multi-factor authentication combines different factor types',
            'Map three application roles to the resources and actions each needs',
            'Apply least privilege to reduce one role’s unnecessary access',
          ],
        ),
        RoadmapTopic(
          id: 'encryption_fundamentals',
          title: 'Encryption Fundamentals',
          description:
              'Learn how encryption, hashing and digital signatures protect data.',
          difficulty: 'Beginner',
          objectives: [
            'Distinguish encryption, hashing, and digital signatures by purpose and reversibility',
            'Compare when symmetric and public-key cryptography are commonly used',
            'Explain how a digital signature supports integrity and authenticity',
            'Identify the issuer, subject, and validity period in a browser certificate view',
            'Describe the role of TLS in protecting data in transit',
          ],
        ),
        RoadmapTopic(
          id: 'security_policies_risk',
          title: 'Security Policies and Risk',
          description:
              'Understand security policies, vulnerabilities, threats and how risk is managed.',
          difficulty: 'Beginner',
          objectives: [
            'Identify an asset, threat, vulnerability, and control in a short case study',
            'Estimate likelihood and impact for a stated risk and explain the rating',
            'Choose and justify an accept, avoid, transfer, or mitigate response',
            'Turn one security policy requirement into a verifiable user action',
            'Describe how awareness training supports, but does not replace, technical controls',
          ],
        ),
        RoadmapTopic(
          id: 'common_security_technologies',
          title: 'Common Security Technologies',
          description:
              'Learn the main defensive technologies used to protect networks and systems.',
          difficulty: 'Beginner',
          objectives: [
            'Compare a firewall, IDS, and IPS by their purpose and response to traffic',
            'Identify endpoint protection and VPN roles in a small organization scenario',
            'Distinguish security monitoring from a control that directly blocks activity',
            'Choose a suitable control for a stated network or device risk',
            'Explain one limitation of relying on a single security technology',
          ],
        ),
      ],
    ),

    // ====================== STAGE 3 ======================
    RoadmapStage(
      id: 'practical_security_awareness',
      title: 'Everyday Defensive Practices',
      description:
          'Use repeatable account, communication, and device practices to reduce common personal risks.',
      topics: [
        RoadmapTopic(
          id: 'password_security',
          title: 'Password Security',
          description:
              'Learn how to create and manage strong passwords and protect credentials.',
          difficulty: 'Beginner',
          objectives: [
            'Create a unique passphrase and explain how length and uniqueness reduce guessing and reuse risk',
            'Use a password manager to generate and store a unique credential',
            'Explain how credential reuse enables credential-stuffing attacks',
            'Enable multi-factor authentication on an account and identify its factor types',
            'Describe what to do if a credential may have been exposed',
          ],
        ),
        RoadmapTopic(
          id: 'social_engineering_awareness',
          title: 'Social Engineering Awareness',
          description:
              'Learn how to recognize and respond to social engineering and phishing attacks.',
          difficulty: 'Beginner',
          objectives: [
            'Identify sender, urgency, link, and attachment warning signs in a sample message',
            'Verify an unexpected request using a separate, trusted contact channel',
            'Distinguish phishing from targeted spear phishing using scenario details',
            'Describe how to report a suspicious message without opening its attachment or link',
            'Choose a safe response to a request for a password or one-time code',
          ],
        ),
        RoadmapTopic(
          id: 'personal_device_security',
          title: 'Personal Device Security',
          description:
              'Learn practical steps to secure personal devices and data.',
          difficulty: 'Beginner',
          objectives: [
            'Enable automatic updates and verify the operating system reports no pending security updates',
            'Review application permissions and remove access that is not needed',
            'Check whether device encryption and a screen lock are enabled',
            'Create a backup and verify that a sample file can be restored',
            'Compare safe options for connecting through a public or home network',
          ],
        ),
      ],
    ),
  ],
);
