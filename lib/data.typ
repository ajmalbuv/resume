// --- Personal Information ---
#let personal = (
  name: "AJMAL BASHEER",
  title: "Software Engineer — Mobile & Backend",
  location: "Bengaluru, Karnataka",
  phone: "+91 9496444520",
  email: "ajmalbuv@gmail.com",
  linkedin: "linkedin.com/in/ajmalbuv",
  github: "github.com/ajmalbuv",
  website: "https://ajmalbuv.pages.dev",
)

// --- Summary ---
#let summary = [Mobile and backend software engineer with 1+ year of professional experience delivering cross-platform production apps (Flutter, Dart, Firebase) and scalable REST API backends (Node.js, Django, PostgreSQL). Shipped the official app for one of Asia's largest fintech conferences (80,000+ attendees). Focused on clean architecture, performance optimization, and end-to-end production deployments.]

// --- Education ---
#let education = (
  (
    school: "Krupanidhi Degree College",
    location: "Bengaluru, Karnataka",
    degree: "Bachelor of Computer Applications",
    date: "Aug 2021 -- July 2024",
  ),
  (
    school: "MIC Higher Secondary School",
    location: "Malappuram, Kerala",
    degree: "Commerce",
    date: "June 2017 -- March 2019",
  ),
)

// --- Experience ---
#let experience = (
  (
    company: "ETAYA INNOVATIONS Pvt Ltd",
    location: "Bengaluru, Karnataka",
    role: "Software Engineer — Mobile (Flutter)",
    date: "Nov 2024 -- July 2026",
    items: (
      [*High-Scale Event App (Android & iOS):* Led end-to-end Flutter development of the official companion app for one of Asia's largest fintech conferences (80,000+ attendees, 100+ countries, 350+ sessions, Mumbai). Delivered real-time session scheduling, speaker profiles, push notifications, and venue navigation at conference scale.],
      [*Cross-Platform Mobile Engineering:* Engineered production-grade Flutter/Dart applications for Android and iOS, applying clean architecture (feature-first layering), Provider-based state management, and responsive custom UI components.],
      [*Firebase & REST API Integration:* Integrated Firebase Auth, Firestore, Cloud Messaging (FCM), and Crashlytics alongside RESTful APIs for real-time data sync, secure authentication, and actionable crash reporting.],
      [*Performance Engineering:* Reduced widget rebuild overhead via selective Consumer scoping and const constructors; implemented lazy list loading and request debouncing, achieving measurably smoother frame rates and faster cold-start times.],
      [*Quality & Release Engineering:* Maintained test coverage with Flutter unit and widget tests; monitored production stability via Crashlytics dashboards and managed Play Store / App Store release cycles.],
    ),
  ),
  (
    company: "WIMD Technologies Pvt Ltd",
    location: "Bengaluru, Karnataka",
    role: "Backend Engineer Intern",
    date: "May 2024 -- June 2024",
    items: (
      [*REST API Development:* Designed and shipped RESTful APIs in Node.js with JWT-based authentication and role-based access control (RBAC), enabling secure, scoped data exchange across client applications.],
      [*Database Design & Indexing:* Modelled and indexed MongoDB collections to support efficient query patterns; improved average query response time through targeted index strategy.],
      [*API Testing & Quality:* Authored and executed automated API test suites in Postman across full CRUD lifecycles; identified and resolved integration defects before production handoff.],
    ),
  ),
)

// --- Projects ---
#let projects = (
  (
    title: "EduManage",
    url: "https://github.com/ajmalbuv/EduManage",
    tech: "Python, Django, PostgreSQL, Docker",
    date: "July 2024",
    items: (
      [*Developed and Deployed Scalable Web Application:* Built an end-to-end web application using Django and PostgreSQL, enhancing data management and administrative efficiency for users.],
      [*Cross-Platform Deployment for High Availability:* Implemented on an Ubuntu VPS with Gunicorn and Certbot for SSL, as well as Vercel using serverless functions, ensuring 99%+ uptime.],
      [*Optimized Database and Security:* Designed efficient database schemas and deployed SSL encryption to secure user data, achieving a 30% improvement in query performance.],
      [*Collaborative Version Control:* Leveraged GitHub for collaborative development, enhancing workflow efficiency and documentation for seamless project management.],
    ),
  ),
)

// --- Skills ---
#let skills = (
  "Full Stack Development": [Python, Django, JavaScript, Node.js, REST APIs],
  "Mobile & UI Development": [Flutter, Dart, HTML5, Next.js, React],
  "Databases & Cloud": [PostgreSQL, MongoDB, Firebase, Oracle Cloud],
  "DevOps & Deployment": [Docker, Git, Vercel, Ubuntu VPS, CI/CD Pipelines],
  "Testing & Debugging": [Postman, Crashlytics, Flutter Test, UI Testing],
  "Performance & Optimization": [API Optimization, Query Performance Tuning],
)

// --- Languages ---
// Structured records: name (string) + level (e.g., Native · Full Professional · Professional Working · Conversational)
// Rendered as a sidebar section in resume-visual.typ and as the last row in Skills & Competencies in classic templates.
// Leave empty `()` or `none` to hide languages automatically across all templates.
#let languages = (
  (name: "Malayalam", level: "Native"),
  (name: "English",   level: "Full Professional"),
  (name: "Hindi",     level: "Conversational"),
)

// --- Personal / Identity Details (Optional) ---
// Uncomment or add any custom fields (e.g., DOB, Driving License, Passport, Nationality, Visa).
// You can also add `dob`, `license`, `passport`, `nationality`, or `visa` directly inside `personal` above.
// Leave empty `()` to hide this section automatically.
#let details = (
  // (label: "Date of Birth", value: "DD MMM YYYY", icon: "calendar"),
  // (label: "Nationality", value: "Indian", icon: "globe"),
  // (label: "Driving License", value: "KL-XX-XXXXXXXXXXX", icon: "license"),
  // (label: "Passport No.", value: "X0000000", icon: "passport"),
  // (label: "Visa Status", value: "Employment Visa", icon: "id"),
)

