import 'cybersecurity_fundamentals_roadmap.dart';

const webSecurityRoadmap = CareerRoadmap(
  id: 'web_application_security',
  title: 'Web Application Security',
  description:
      'Learn how web applications work, assess common vulnerabilities, and communicate practical fixes.',
  stages: [
    RoadmapStage(
      id: 'web_foundations',
      title: 'Web Foundations',
      description:
          'Build a practical understanding of HTTP, application architecture, authentication, and interception tools.',
      topics: [
        RoadmapTopic(
          id: 'web_http_and_sessions',
          title: 'HTTP and Sessions',
          description:
              'Understand requests, responses, cookies, and session handling in web applications.',
          difficulty: 'Beginner',
          objectives: [
            'Explain HTTP requests and responses',
            'Describe cookies and sessions',
            'Inspect request headers',
          ],
        ),
        RoadmapTopic(
          id: 'web_app_architecture_auth',
          title: 'Web Architecture and Authentication',
          description:
              'Explore browser, server, database, and authentication interactions.',
          difficulty: 'Beginner',
          objectives: [
            'Map a web application architecture',
            'Compare authentication mechanisms',
            'Trace a login request',
          ],
          prerequisites: ['web_http_and_sessions'],
        ),
        RoadmapTopic(
          id: 'web_burp_proxy_basics',
          title: 'Burp Proxy Basics',
          description:
              'Use an HTTP interception proxy safely to inspect and repeat authorized lab traffic.',
          difficulty: 'Beginner',
          objectives: [
            'Configure a browser for Burp Proxy',
            'Inspect intercepted traffic',
            'Repeat a request in an authorized lab',
          ],
          prerequisites: ['web_http_and_sessions'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'web_common_vulnerabilities',
      title: 'Common Vulnerabilities',
      description:
          'Study injection, client-side scripting, authentication, access control, and request-forging risks.',
      topics: [
        RoadmapTopic(
          id: 'web_injection_sqli',
          title: 'SQL Injection',
          description:
              'Recognize unsafe database query handling and validate parameterized-query defenses.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain SQL injection',
            'Identify risky query handling',
            'Implement parameterized queries',
          ],
          prerequisites: ['web_app_architecture_auth'],
        ),
        RoadmapTopic(
          id: 'web_xss',
          title: 'Cross-Site Scripting',
          description:
              'Understand how untrusted content can execute in a browser and how output encoding helps.',
          difficulty: 'Intermediate',
          objectives: [
            'Compare reflected and stored XSS',
            'Identify unsafe output contexts',
            'Apply context-sensitive encoding',
          ],
          prerequisites: ['web_http_and_sessions'],
        ),
        RoadmapTopic(
          id: 'web_broken_authentication',
          title: 'Broken Authentication',
          description:
              'Assess weak login and session controls in an authorized test environment.',
          difficulty: 'Intermediate',
          objectives: [
            'Identify session weaknesses',
            'Explain secure password handling',
            'Verify account recovery controls',
          ],
          prerequisites: ['web_app_architecture_auth'],
        ),
        RoadmapTopic(
          id: 'web_access_control_idor',
          title: 'Access Control and IDOR',
          description:
              'Check whether server-side authorization is enforced for objects and actions.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain vertical and horizontal access control',
            'Recognize insecure object references',
            'Design authorization checks',
          ],
          prerequisites: ['web_app_architecture_auth'],
        ),
        RoadmapTopic(
          id: 'web_csrf_ssrf',
          title: 'CSRF and SSRF',
          description:
              'Distinguish cross-site request forgery from server-side request forgery and their defenses.',
          difficulty: 'Intermediate',
          objectives: [
            'Explain CSRF trust assumptions',
            'Explain SSRF server-side requests',
            'Describe controls for both risks',
          ],
          prerequisites: ['web_http_and_sessions'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'web_defence_testing',
      title: 'Defence and Testing',
      description:
          'Apply secure coding principles and follow a structured web testing workflow.',
      topics: [
        RoadmapTopic(
          id: 'web_secure_coding_practices',
          title: 'Secure Coding Practices',
          description:
              'Use validation, encoding, authorization, secrets management, and secure dependencies.',
          difficulty: 'Intermediate',
          objectives: [
            'Describe input validation',
            'Apply output encoding',
            'Explain secure secret handling',
          ],
          prerequisites: [
            'web_injection_sqli',
            'web_xss',
            'web_access_control_idor',
          ],
        ),
        RoadmapTopic(
          id: 'web_testing_and_reporting',
          title: 'Testing and Reporting',
          description:
              'Plan authorized tests and produce clear, reproducible web security findings.',
          difficulty: 'Intermediate',
          objectives: [
            'Create a scoped test plan',
            'Validate findings safely',
            'Write evidence-based remediation guidance',
          ],
          prerequisites: ['web_secure_coding_practices', 'web_csrf_ssrf'],
        ),
      ],
    ),
  ],
);
