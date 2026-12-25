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
            'Identify the method, path, headers, and body in a sample HTTP request',
            'Interpret a response status code and selected response headers',
            'Trace how a cookie maintains a session across two requests',
            'Inspect a local practice request using browser developer tools',
          ],
        ),
        RoadmapTopic(
          id: 'web_app_architecture_auth',
          title: 'Web Architecture and Authentication',
          description:
              'Explore browser, server, database, and authentication interactions.',
          difficulty: 'Beginner',
          objectives: [
            'Diagram browser, application server, and database responsibilities',
            'Differentiate authentication from authorization with a login example',
            'Trace a login request from form submission to session creation',
            'Compare cookie and bearer-token approaches using stated requirements',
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
            'Configure a browser to proxy traffic to a local authorized lab',
            'Identify request and response fields in intercepted lab traffic',
            'Repeat an unchanged request and compare the returned status and body',
            'Keep proxy testing within the explicitly authorized lab scope',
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
            'Explain how untrusted input can change the meaning of a database query',
            'Identify unsafe string concatenation in a small code example',
            'Rewrite the example using parameterized queries',
            'Explain how least-privilege database accounts limit impact',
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
            'Differentiate reflected and stored XSS by how input reaches another user',
            'Identify unsafe rendering in HTML, attribute, and script contexts',
            'Choose context-sensitive encoding for a stated output location',
            'Describe how a restrictive Content Security Policy can add defense in depth',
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
            'Identify session lifecycle weaknesses in a provided test case',
            'Describe secure password storage using salted, adaptive password hashing',
            'Evaluate a password-reset flow for token expiry, reuse, and account disclosure',
            'Recommend controls for login throttling and session invalidation',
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
            'Differentiate horizontal and vertical authorization failures with examples',
            'Identify an insecure direct object reference in a local lab scenario',
            'Build an authorization matrix for users, objects, and permitted actions',
            'Specify a server-side ownership check for a requested object',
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
            'Differentiate CSRF browser requests from SSRF server-side requests',
            'Identify the trust assumption that makes each scenario risky',
            'Select CSRF defenses such as anti-CSRF tokens and appropriate cookie settings',
            'Recommend SSRF controls using destination allowlists and restricted egress',
          ],
          prerequisites: ['web_http_and_sessions'],
        ),
      ],
    ),
    RoadmapStage(
      id: 'web_defence_testing',
      title: 'Secure Development and Testing',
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
            'Add server-side allowlist validation to a local practice form',
            'Apply output encoding appropriate to an HTML rendering context',
            'Store a lab secret outside source code and restrict its access',
            'Select a secure dependency update and review step for a small project',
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
            'Write a test plan that states authorization, scope, exclusions, and safety limits',
            'Reproduce and validate a finding only in the authorized test environment',
            'Document steps, evidence, impact, and uncertainty without exposing unnecessary data',
            'Recommend a specific fix and describe how to retest it',
          ],
          prerequisites: ['web_secure_coding_practices', 'web_csrf_ssrf'],
        ),
      ],
    ),
  ],
);
