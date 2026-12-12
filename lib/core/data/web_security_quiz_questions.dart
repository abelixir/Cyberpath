import 'quiz_questions.dart';

const webSecurityQuizQuestions = <String, List<QuizQuestion>>{
  'web_http_and_sessions': [
    QuizQuestion('HTTP is a:', [
      'Request and response protocol',
      'Database encryption key',
      'Linux firewall',
    ], 'HTTP defines communication between clients and servers.'),
    QuizQuestion('A 404 status means:', [
      'The requested resource was not found',
      'The server encrypted the page',
      'The browser has no cookies',
    ], '404 indicates a missing resource.'),
    QuizQuestion(
      'A session cookie helps:',
      [
        'Associate requests with a session',
        'Increase page image size',
        'Compile the server',
      ],
      'Cookies carry session state in subsequent requests.',
    ),
    QuizQuestion(
      'HTTP request headers include:',
      [
        'Metadata such as Host and Accept',
        'Only database tables',
        'Only server passwords',
      ],
      'Headers describe requests and client preferences.',
    ),
  ],
  'web_app_architecture_auth': [
    QuizQuestion(
      'A typical web application has:',
      [
        'Browser, server and data components',
        'Only a keyboard',
        'Only static wallpapers',
      ],
      'Web apps span client, server and often data stores.',
    ),
    QuizQuestion(
      'Authentication verifies:',
      [
        'A user or system identity',
        'What every user may do',
        'The page background',
      ],
      'Authentication answers who is requesting access.',
    ),
    QuizQuestion(
      'Authorization verifies:',
      [
        'Permitted actions and resources',
        'A username format',
        'A browser version',
      ],
      'Authorization decides what an identity can access.',
    ),
    QuizQuestion(
      'A login request is normally sent to:',
      [
        'A server authentication endpoint',
        'A DNS cache only',
        'A local printer',
      ],
      'The server validates submitted identity data.',
    ),
  ],
  'web_burp_proxy_basics': [
    QuizQuestion(
      'Burp Proxy is used to:',
      [
        'Inspect and modify authorized HTTP traffic',
        'Compile operating systems',
        'Crack Wi-Fi passwords',
      ],
      'The proxy intercepts web traffic for analysis in a lab.',
    ),
    QuizQuestion(
      'Before interception, a browser should:',
      [
        'Use the proxy listener setting',
        'Disable every extension',
        'Change its monitor',
      ],
      'The browser must send traffic to the proxy listener.',
    ),
    QuizQuestion(
      'Repeater is mainly used to:',
      [
        'Send an edited request again',
        'Scan all open ports',
        'Create a DNS server',
      ],
      'Repeater supports controlled request repetition.',
    ),
    QuizQuestion('Proxy testing should stay within:', [
      'A defined authorized scope',
      'Every public website',
      'A corporate server outside scope',
    ], 'Testing must remain authorized.'),
  ],
  'web_injection_sqli': [
    QuizQuestion(
      'SQL injection occurs when:',
      [
        'Untrusted input changes SQL logic',
        'A server caches static files',
        'A browser uses HTTPS',
      ],
      'Unsafe query construction lets input alter SQL behavior.',
    ),
    QuizQuestion(
      'Parameterized queries keep:',
      [
        'Input separate from SQL code',
        'Passwords in URLs',
        'Database names secret automatically',
      ],
      'Placeholders prevent input from becoming SQL syntax.',
    ),
    QuizQuestion(
      'Least privilege limits:',
      [
        'Database actions available to the app',
        'Browser screen size',
        'HTTP status codes',
      ],
      'The app account should have only needed privileges.',
    ),
    QuizQuestion(
      'A SQL error may help reveal:',
      [
        'The database technology or query behavior',
        'The user’s password manager',
        'The site theme',
      ],
      'Errors can disclose useful implementation details.',
    ),
  ],
  'web_xss': [
    QuizQuestion(
      'XSS injects executable content into:',
      ['A victim’s browser context', 'A database cable', 'A DNS root zone'],
      'XSS runs attacker-controlled script in a browser.',
    ),
    QuizQuestion(
      'Reflected XSS is delivered through:',
      [
        'A request that reflects input in a response',
        'A server startup script',
        'A password reset file',
      ],
      'The malicious input is reflected in the response.',
    ),
    QuizQuestion('Stored XSS is saved by:', [
      'The application and later displayed',
      'The browser cache only',
      'The operating system kernel',
    ], 'Stored input persists in application data.'),
    QuizQuestion(
      'Context-sensitive output encoding helps:',
      [
        'Prevent injected browser content',
        'Encrypt every HTTP request',
        'Create stronger passwords',
      ],
      'Encoding depends on whether output is HTML, attributes or scripts.',
    ),
  ],
  'web_broken_authentication': [
    QuizQuestion(
      'Broken authentication weakens:',
      [
        'Identity or session verification',
        'Network cable quality',
        'CSS rendering',
      ],
      'It allows unauthorized identity or session use.',
    ),
    QuizQuestion('Session IDs should:', [
      'Be random and protected',
      'Be a predictable username',
      'Be shared in URLs',
    ], 'Strong random IDs resist guessing and disclosure.'),
    QuizQuestion(
      'A secure password reset should:',
      [
        'Use validated, short-lived recovery tokens',
        'Reveal the old password',
        'Use the same token forever',
      ],
      'Tokens should expire and be tied to the correct account.',
    ),
    QuizQuestion(
      'After logout, a session token should:',
      [
        'No longer be usable',
        'Become the account password',
        'Remain valid indefinitely',
      ],
      'Server-side invalidation prevents reuse.',
    ),
  ],
  'web_access_control_idor': [
    QuizQuestion(
      'IDOR occurs when:',
      [
        'Object references lack authorization checks',
        'A database uses TLS',
        'A page uses a long URL',
      ],
      'The server must check whether the user may access each object.',
    ),
    QuizQuestion(
      'Horizontal access control separates:',
      ['Users with equal roles', 'HTTP and DNS', 'Desktop and mobile screens'],
      'It prevents users from accessing peers’ objects.',
    ),
    QuizQuestion(
      'Vertical access control separates:',
      [
        'Users with different privilege levels',
        'TCP and UDP',
        'Images and text',
      ],
      'It prevents lower privilege users from accessing admin functions.',
    ),
    QuizQuestion(
      'Authorization should be enforced:',
      ['Server-side', 'Only in a hidden form field', 'Only by page colour'],
      'Client-side controls are not authoritative.',
    ),
  ],
  'web_csrf_ssrf': [
    QuizQuestion(
      'CSRF can cause:',
      [
        'An unwanted request as a logged-in user',
        'A server to scan every subnet',
        'A browser to ignore HTTPS',
      ],
      'The browser submits requests using the victim’s session.',
    ),
    QuizQuestion(
      'CSRF defenses include:',
      ['Unpredictable request tokens', 'A larger font', 'A public session ID'],
      'Tokens bind protected actions to the legitimate session.',
    ),
    QuizQuestion('SSRF makes a server:', [
      'Request a resource chosen through its own logic',
      'Store a browser cookie',
      'Run client JavaScript',
    ], 'The server becomes the request origin.'),
    QuizQuestion(
      'SSRF defenses should restrict:',
      [
        'Allowed destinations and protocols',
        'HTML colour names',
        'Every HTTP method',
      ],
      'Allowlisting reduces access to internal or unintended services.',
    ),
  ],
  'web_secure_coding_practices': [
    QuizQuestion('Input validation should:', [
      'Check type and allowed values',
      'Assume the database is safe',
      'Depend only on browser code',
    ], 'Server-side validation reduces unsafe input.'),
    QuizQuestion('Secrets should be:', [
      'Stored outside source code',
      'Posted in a URL',
      'Committed to version control',
    ], 'Secrets need protected configuration and access.'),
    QuizQuestion(
      'Secure dependencies should be:',
      ['Updated and monitored', 'Never reviewed', 'Pinned without patching'],
      'Known vulnerable libraries require active patching.',
    ),
    QuizQuestion(
      'Output encoding should match:',
      ['The output context', 'The server language only', 'The network port'],
      'HTML, attribute and JavaScript contexts need different encoding.',
    ),
  ],
  'web_testing_and_reporting': [
    QuizQuestion(
      'A scoped web test should:',
      [
        'Have written target and method boundaries',
        'Test every public site',
        'Ignore application owners',
      ],
      'Authorization and scope keep testing controlled.',
    ),
    QuizQuestion(
      'A good finding includes:',
      [
        'Evidence, impact and remediation',
        'Only a screenshot',
        'An unverified guess',
      ],
      'Clear evidence supports remediation decisions.',
    ),
    QuizQuestion(
      'Testing an attack claim should:',
      [
        'Use the minimum needed to validate impact',
        'Disable every defense',
        'Delete evidence',
      ],
      'Validation should stay safe and reproducible.',
    ),
    QuizQuestion('Retesting confirms:', [
      'A remediation is effective',
      'The original finding was fictional',
      'The report has no evidence',
    ], 'Retesting verifies that the fix closes the issue.'),
  ],
};
