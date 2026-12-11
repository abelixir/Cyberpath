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
      'Introduce beginners to cybersecurity concepts, security principles, common threats and defensive practices.',
  stages: [
    // ====================== STAGE 1 ======================
    RoadmapStage(
      id: 'intro_to_cybersecurity',
      title: 'Introduction to Cybersecurity',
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
            'Define cybersecurity',
            'Explain why cybersecurity is important',
            'Differentiate information security and cybersecurity',
            'Describe personal, organizational and national security needs',
            'List common cybersecurity career paths',
          ],
        ),
        RoadmapTopic(
          id: 'cia_triad',
          title: 'CIA Triad',
          description:
              'Learn the three core principles of security: Confidentiality, Integrity and Availability.',
          difficulty: 'Beginner',
          objectives: [
            'Explain Confidentiality',
            'Explain Integrity',
            'Explain Availability',
            'Give real-world examples of security failures',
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
            'Describe network security',
            'Describe application security',
            'Describe information security',
            'Describe cloud security',
            'Describe endpoint security',
            'Describe operational security',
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
            'Explain malware',
            'Explain phishing',
            'Explain social engineering',
            'Explain password attacks',
            'Explain insider threats',
            'Explain denial-of-service attacks',
          ],
          prerequisites: ['what_is_cybersecurity'],
        ),
      ],
    ),

    // ====================== STAGE 2 ======================
    RoadmapStage(
      id: 'security_principles',
      title: 'Security Principles',
      description:
          'Learn the core principles and technologies that protect systems and data.',
      topics: [
        RoadmapTopic(
          id: 'authentication_authorization',
          title: 'Authentication and Authorization',
          description:
              'Understand how systems verify identity and control access to resources.',
          difficulty: 'Beginner',
          objectives: [
            'Explain identification',
            'Explain authentication',
            'Explain authorization',
            'Describe multi-factor authentication',
            'Explain access control',
          ],
        ),
        RoadmapTopic(
          id: 'encryption_fundamentals',
          title: 'Encryption Fundamentals',
          description:
              'Learn how encryption, hashing and digital signatures protect data.',
          difficulty: 'Beginner',
          objectives: [
            'Explain plaintext and ciphertext',
            'Describe symmetric encryption',
            'Describe asymmetric encryption',
            'Explain hashing',
            'Explain digital signatures',
            'Explain certificates',
          ],
        ),
        RoadmapTopic(
          id: 'security_policies_risk',
          title: 'Security Policies and Risk',
          description:
              'Understand security policies, vulnerabilities, threats and how risk is managed.',
          difficulty: 'Beginner',
          objectives: [
            'Explain security policies',
            'Differentiate vulnerabilities and threats',
            'Describe risk assessment',
            'Describe risk mitigation',
            'Explain the importance of security awareness',
          ],
        ),
        RoadmapTopic(
          id: 'common_security_technologies',
          title: 'Common Security Technologies',
          description:
              'Learn the main defensive technologies used to protect networks and systems.',
          difficulty: 'Beginner',
          objectives: [
            'Explain firewalls',
            'Explain antivirus and endpoint protection',
            'Explain IDS and IPS',
            'Explain VPNs',
            'Describe security monitoring',
          ],
        ),
      ],
    ),

    // ====================== STAGE 3 ======================
    RoadmapStage(
      id: 'practical_security_awareness',
      title: 'Practical Security Awareness',
      description:
          'Apply security knowledge to everyday practices and personal protection.',
      topics: [
        RoadmapTopic(
          id: 'password_security',
          title: 'Password Security',
          description:
              'Learn how to create and manage strong passwords and protect credentials.',
          difficulty: 'Beginner',
          objectives: [
            'Explain password strength',
            'Describe password managers',
            'Explain the danger of password reuse',
            'Describe multi-factor authentication',
            'Explain credential protection',
          ],
        ),
        RoadmapTopic(
          id: 'social_engineering_awareness',
          title: 'Social Engineering Awareness',
          description:
              'Learn how to recognize and respond to social engineering and phishing attacks.',
          difficulty: 'Beginner',
          objectives: [
            'Identify phishing attempts',
            'Explain email security practices',
            'Recognize impersonation attacks',
            'Identify suspicious links and attachments',
            'Describe safe reporting procedures',
          ],
        ),
        RoadmapTopic(
          id: 'personal_device_security',
          title: 'Personal Device Security',
          description:
              'Learn practical steps to secure personal devices and data.',
          difficulty: 'Beginner',
          objectives: [
            'Explain the importance of operating system updates',
            'Manage application permissions',
            'Describe device encryption',
            'Explain the value of backups',
            'Practice safe network usage',
          ],
        ),
      ],
    ),
  ],
);
