import 'quiz_questions.dart';

const webSecurityQuizQuestions = <String, List<QuizQuestion>>{
  'web_http_and_sessions': [
    QuizQuestion(
      'HTTP is a:',
      [
        'Request and response protocol',
        'Name-resolution protocol',
        'Remote file-transfer protocol',
      ],
      'HTTP defines communication between clients and servers.',
      correctAnswer: 'Request and response protocol',
    ),
    QuizQuestion(
      'A 404 status means:',
      [
        'The requested resource was not found',
        'The server redirected the request',
        'The browser rejected the cookie',
      ],
      '404 indicates a missing resource.',
      correctAnswer: 'The requested resource was not found',
    ),
    QuizQuestion(
      'A session cookie helps:',
      [
        'Associate requests with a session',
        'Increase page response size',
        'Cache the server response',
      ],
      'Cookies carry session state in subsequent requests.',
      correctAnswer: 'Associate requests with a session',
    ),
    QuizQuestion(
      'HTTP request headers include:',
      [
        'Metadata such as Host and Accept',
        'Only database query text',
        'Only authentication cookies',
      ],
      'Headers describe requests and client preferences.',
      correctAnswer: 'Metadata such as Host and Accept',
    ),
  ],
  'web_app_architecture_auth': [
    QuizQuestion(
      'A typical web application has:',
      [
        'Browser, server and data components',
        'Only a database server',
        'Only a static HTML file',
      ],
      'Web apps span client, server and often data stores.',
      correctAnswer: 'Browser, server and data components',
    ),
    QuizQuestion(
      'Authentication verifies:',
      [
        'A user or system identity',
        'What every user may do',
        'The browser cache state',
      ],
      'Authentication answers who is requesting access.',
      correctAnswer: 'A user or system identity',
    ),
    QuizQuestion(
      'Authorization verifies:',
      [
        'Permitted actions and resources',
        'A username format',
        'A browser window size',
      ],
      'Authorization decides what an identity can access.',
      correctAnswer: 'Permitted actions and resources',
    ),
    QuizQuestion(
      'Which component is responsible for validating credentials in a typical web application?',
      [
        'The application authentication service',
        'The reverse proxy that forwards the request',
        'The static asset server that serves images and stylesheets',
      ],
      'A reverse proxy may route the request, but the application authentication service validates identity data.',
      correctAnswer: 'The application authentication service',
    ),
  ],
  'web_burp_proxy_basics': [
    QuizQuestion(
      'Burp Proxy is used to:',
      [
        'Inspect and modify authorized HTTP traffic',
        'Compile application source code',
        'Analyze local DNS records',
      ],
      'The proxy intercepts web traffic for analysis in a lab.',
      correctAnswer: 'Inspect and modify authorized HTTP traffic',
    ),
    QuizQuestion(
      'For HTTPS interception, in addition to proxying traffic, the browser may need to:',
      [
        'Trust the configured lab proxy certificate',
        'Install the proxy certificate on the destination application server',
        'Disable certificate validation for all websites',
      ],
      'Trusting the lab proxy certificate enables inspection of TLS traffic; disabling validation broadly weakens browser security.',
      correctAnswer: 'Trust the configured lab proxy certificate',
    ),
    QuizQuestion(
      'Repeater is mainly used to:',
      [
        'Send an edited request again',
        'Scan all open ports',
        'Configure a DNS record',
      ],
      'Repeater supports controlled request repetition.',
      correctAnswer: 'Send an edited request again',
    ),
    QuizQuestion(
      'Proxy testing should stay within:',
      [
        'A defined authorized scope',
        'Any public training website',
        'An external production server',
      ],
      'Testing must remain authorized.',
      correctAnswer: 'A defined authorized scope',
    ),
  ],
  'web_injection_sqli': [
    QuizQuestion(
      'SQL injection occurs when:',
      [
        'Untrusted input changes SQL logic',
        'A server caches static files',
        'A browser sends a GET request',
      ],
      'Unsafe query construction lets input alter SQL behavior.',
      correctAnswer: 'Untrusted input changes SQL logic',
    ),
    QuizQuestion(
      'Parameterized queries keep:',
      [
        'Input separate from SQL code',
        'Passwords in URLs',
        'Database credentials automatically',
      ],
      'Placeholders prevent input from becoming SQL syntax.',
      correctAnswer: 'Input separate from SQL code',
    ),
    QuizQuestion(
      'Least privilege limits:',
      [
        'Database actions available to the app',
        'Browser cache storage for client data',
        'HTTP response headers for client requests',
      ],
      'The app account should have only needed privileges.',
      correctAnswer: 'Database actions available to the app',
    ),
    QuizQuestion(
      'A SQL error may help reveal:',
      [
        'The database technology or query behavior',
        'The application server address',
        'The user’s browser history',
      ],
      'Errors can disclose useful implementation details.',
      correctAnswer: 'The database technology or query behavior',
    ),
  ],
  'web_xss': [
    QuizQuestion(
      'XSS injects executable content into:',
      [
        'A victim’s browser context',
        'A database server context',
        'A DNS response context',
      ],
      'XSS runs attacker-controlled script in a browser.',
      correctAnswer: 'A victim’s browser context',
    ),
    QuizQuestion(
      'Reflected XSS is delivered through:',
      [
        'A request that reflects input in a response',
        'A server configuration setting',
        'A password policy document',
      ],
      'The malicious input is reflected in the response.',
      correctAnswer: 'A request that reflects input in a response',
    ),
    QuizQuestion(
      'Stored XSS is saved by:',
      [
        'The application and later displayed',
        'The browser cache only',
        'The application server cache',
      ],
      'Stored input persists in application data.',
      correctAnswer: 'The application and later displayed',
    ),
    QuizQuestion(
      'Context-sensitive output encoding helps:',
      [
        'Prevent injected browser content',
        'Encrypt application cookies',
        'Strengthen database passwords',
      ],
      'Encoding depends on whether output is HTML, attributes or scripts.',
      correctAnswer: 'Prevent injected browser content',
    ),
  ],
  'web_broken_authentication': [
    QuizQuestion(
      'Broken authentication weakens:',
      [
        'Identity or session verification',
        'Network session routing',
        'Page stylesheet rendering',
      ],
      'It allows unauthorized identity or session use.',
      correctAnswer: 'Identity or session verification',
    ),
    QuizQuestion(
      'Session IDs should:',
      [
        'Be random and protected',
        'Be a predictable username',
        'Be shared in URLs',
      ],
      'Strong random IDs resist guessing and disclosure.',
      correctAnswer: 'Be random and protected',
    ),
    QuizQuestion(
      'A secure password reset should:',
      [
        'Use validated, short-lived recovery tokens',
        'Reveal the previous password in account settings',
        'Use the same recovery token for every reset',
      ],
      'Tokens should expire and be tied to the correct account.',
      correctAnswer: 'Use validated, short-lived recovery tokens',
    ),
    QuizQuestion(
      'After logout, a session token should:',
      [
        'No longer be usable',
        'Become the account password',
        'Remain valid indefinitely',
      ],
      'Server-side invalidation prevents reuse.',
      correctAnswer: 'No longer be usable',
    ),
  ],
  'web_access_control_idor': [
    QuizQuestion(
      'IDOR occurs when:',
      [
        'Object references lack authorization checks',
        'A database connection uses pooling',
        'A page uses a public identifier',
      ],
      'The server must check whether the user may access each object.',
      correctAnswer: 'Object references lack authorization checks',
    ),
    QuizQuestion(
      'Horizontal access control separates:',
      ['Users with equal roles', 'HTTP and FTP', 'Users in different networks'],
      'It prevents users from accessing peers’ objects.',
      correctAnswer: 'Users with equal roles',
    ),
    QuizQuestion(
      'Vertical access control separates:',
      [
        'Users with different privilege levels',
        'Client and server certificates',
        'Static and dynamic content',
      ],
      'It prevents lower privilege users from accessing admin functions.',
      correctAnswer: 'Users with different privilege levels',
    ),
    QuizQuestion(
      'Authorization should be enforced:',
      [
        'Server-side',
        'Only in a hidden form field',
        'Only in browser JavaScript',
      ],
      'Client-side controls are not authoritative.',
      correctAnswer: 'Server-side',
    ),
  ],
  'web_csrf_ssrf': [
    QuizQuestion(
      'CSRF can cause:',
      [
        'An unwanted request as a logged-in user',
        'A server to scan every subnet',
        'A browser to ignore certificate errors',
      ],
      'The browser submits requests using the victim’s session.',
      correctAnswer: 'An unwanted request as a logged-in user',
    ),
    QuizQuestion(
      'CSRF defenses include:',
      [
        'Unpredictable request tokens',
        'A response cache header',
        'A public session ID',
      ],
      'Tokens bind protected actions to the legitimate session.',
      correctAnswer: 'Unpredictable request tokens',
    ),
    QuizQuestion(
      'SSRF makes a server:',
      [
        'Request a resource chosen through its own logic',
        'Store session cookies for each browser request',
        'Read client cookies from the application server',
      ],
      'The server becomes the request origin.',
      correctAnswer: 'Request a resource chosen through its own logic',
    ),
    QuizQuestion(
      'SSRF defenses should restrict:',
      [
        'Allowed destinations and protocols',
        'Static HTML resources',
        'Authenticated HTTP methods',
      ],
      'Allowlisting reduces access to internal or unintended services.',
      correctAnswer: 'Allowed destinations and protocols',
    ),
  ],
  'web_secure_coding_practices': [
    QuizQuestion(
      'Input validation should:',
      [
        'Check type and allowed values',
        'Trust framework-provided types',
        'Depend only on client-side checks',
      ],
      'Server-side validation reduces unsafe input.',
      correctAnswer: 'Check type and allowed values',
    ),
    QuizQuestion(
      'Secrets should be:',
      [
        'Stored outside source code',
        'Posted in a URL',
        'Committed to version control',
      ],
      'Secrets need protected configuration and access.',
      correctAnswer: 'Stored outside source code',
    ),
    QuizQuestion(
      'Secure dependencies should be:',
      ['Updated and monitored', 'Never reviewed', 'Pinned without patching'],
      'Known vulnerable libraries require active patching.',
      correctAnswer: 'Updated and monitored',
    ),
    QuizQuestion(
      'Output encoding should match:',
      ['The output context', 'The server language only', 'The network port'],
      'HTML, attribute and JavaScript contexts need different encoding.',
      correctAnswer: 'The output context',
    ),
  ],
  'web_testing_and_reporting': [
    QuizQuestion(
      'A scoped web test should:',
      [
        'Have written target and method boundaries',
        'Test every public application in the organization',
        'Ignore application owners and test without approval',
      ],
      'Authorization and scope keep testing controlled.',
      correctAnswer: 'Have written target and method boundaries',
    ),
    QuizQuestion(
      'A good finding includes:',
      [
        'Evidence, impact and remediation',
        'A screenshot without supporting details',
        'An unverified guess without evidence',
      ],
      'Clear evidence supports remediation decisions.',
      correctAnswer: 'Evidence, impact and remediation',
    ),
    QuizQuestion(
      'Testing an attack claim should:',
      [
        'Use the minimum needed to validate impact',
        'Disable every security control during testing',
        'Delete evidence before documenting the impact',
      ],
      'Validation should stay safe and reproducible.',
      correctAnswer: 'Use the minimum needed to validate impact',
    ),
    QuizQuestion(
      'Retesting confirms:',
      [
        'A remediation is effective',
        'The original finding was fictional',
        'The report has no evidence',
      ],
      'Retesting verifies that the fix closes the issue.',
      correctAnswer: 'A remediation is effective',
    ),
  ],
};
