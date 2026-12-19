-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 19, 2026 at 06:44 AM
-- Server version: 12.3.4-MariaDB-log
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u135934409_sourcewise`
--

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `author` varchar(100) DEFAULT NULL,
  `excerpt` text NOT NULL,
  `body` longtext NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `alt` varchar(255) DEFAULT NULL,
  `meta_title` varchar(255) DEFAULT NULL,
  `meta_description` varchar(300) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `slug`, `category`, `author`, `excerpt`, `body`, `image`, `alt`, `meta_title`, `meta_description`, `is_active`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 'Offshore staffing vs outsourcing: what’s the difference?', 'offshore-staffing-vs-outsourcing', 'Guides', 'Sourcewise team', 'Both get work done overseas, but they work very differently. One hands a task to a shared team; the other gives you a dedicated person who works only for you. Here’s how to tell which one your business needs.', '<p>When UK business owners first look at overseas hiring, two terms come up again and again: <strong>outsourcing</strong> and <strong>offshore staffing</strong>. They sound similar, and some providers use them interchangeably. They are not the same thing, and choosing the wrong one is the most common reason overseas hiring disappoints.</p>\n\n<h2>Outsourcing: you buy an outcome</h2>\n<p>With outsourcing, you hand a task or process to another company. They decide who does the work, how it’s done and how many people are involved. You get the output, usually priced per task, per hour or per project.</p>\n<p>The people working on your account are often shared across several clients. They work in the provider’s systems, follow the provider’s processes and may change from week to week.</p>\n<p>Outsourcing works well for:</p>\n<ul>\n    <li>One-off projects with a clear finish line, such as building a website or migrating data</li>\n    <li>High-volume, standardised work where who does it matters less than the price per unit</li>\n    <li>Tasks you never want to think about again</li>\n</ul>\n\n<h2>Offshore staffing: you add a person to your team</h2>\n<p>With offshore staffing, you get a named professional who works <strong>only for you</strong>. You interview them, you choose them and you direct their work day to day, exactly as you would an employee in your office. They use your email, your Slack or Teams, your CRM and your accounting software.</p>\n<p>The staffing company employs them locally and takes care of everything around the job: payroll, HR, office space, equipment, IT security and attendance. You get one monthly invoice.</p>\n<p>Offshore staffing works well for:</p>\n<ul>\n    <li>Ongoing roles you’d otherwise hire for in the UK, such as a bookkeeper, developer or customer support agent</li>\n    <li>Work that needs knowledge of your business, clients and tone of voice</li>\n    <li>Teams that want to grow capacity without the cost and admin of another UK hire</li>\n</ul>\n\n<h2>The differences that matter day to day</h2>\n<table>\n    <thead><tr><th></th><th>Outsourcing</th><th>Offshore staffing</th></tr></thead>\n    <tbody>\n        <tr><td><strong>Who does the work</strong></td><td>Whoever the provider assigns</td><td>A person you interviewed and chose</td></tr>\n        <tr><td><strong>Shared with other clients?</strong></td><td>Often</td><td>No, they work only for you</td></tr>\n        <tr><td><strong>Who manages the work</strong></td><td>The provider</td><td>You</td></tr>\n        <tr><td><strong>Systems used</strong></td><td>Usually the provider’s</td><td>Yours</td></tr>\n        <tr><td><strong>Knowledge stays with</strong></td><td>The provider</td><td>Your team</td></tr>\n        <tr><td><strong>Pricing</strong></td><td>Per task, hour or project</td><td>Fixed monthly fee</td></tr>\n    </tbody>\n</table>\n\n<h2>Why the difference matters</h2>\n<p>The biggest risk with outsourcing ongoing work is that knowledge never builds up. Every time the person on your account changes, you explain your processes again. Quality varies, and fixing problems means going through an account manager rather than talking to the person doing the work.</p>\n<p>With a dedicated professional, the opposite happens. Six months in, they know your clients, your shortcuts and your standards. They become part of the team, join your meetings and take ownership of their work.</p>\n\n<blockquote>A simple test: if you’d be happy for a different person to do the work every week, outsource it. If you want someone who learns your business and gets better over time, hire a dedicated professional.</blockquote>\n\n<h2>How Sourcewise works</h2>\n<p>Sourcewise provides offshore staffing, not outsourcing. You tell us the role, we send you a shortlist of three pre-screened candidates, and you run the interviews. The person you pick works only for you, on UK hours, inside your systems. We employ, equip and manage them in India, and you receive one monthly invoice in pounds sterling from our UK company.</p>\n<p>If you’re not sure which model suits a role, <a href=\"/#get-started\">tell us about it</a>. We’ll give you an honest answer, even if that answer is “outsource it”.</p>', '4.jfif', 'Two colleagues in conversation', 'Offshore Staffing vs Outsourcing: The Difference Explained', 'Outsourcing hands a task to a shared team. Offshore staffing gives you a dedicated professional who works only for you. Here is how to choose.', 1, '2026-08-12 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(2, 'The true cost of hiring an employee in the UK (it’s not just the salary)', 'true-cost-of-hiring-an-employee-in-the-uk', 'Costs', 'Sourcewise team', 'A £35,000 salary costs your business far more than £35,000. Employer National Insurance, pension contributions, recruitment fees, equipment and desk space all add up. Here’s a worked example.', '<p>When you budget for a new hire, the salary is the number everyone focuses on. But the salary is only the starting point. By the time the person is sitting at a desk, working on a laptop and being paid through payroll, the real cost to your business is considerably higher.</p>\n<p>Here are the costs to plan for, with a worked example at the end.</p>\n\n<h2>1. Employer National Insurance</h2>\n<p>On top of the salary, employers pay Class 1 secondary National Insurance contributions. For the 2025/26 tax year the rate is <strong>15%</strong> on earnings above the secondary threshold of <strong>£5,000 a year</strong>.</p>\n<p>Some small businesses can reduce their bill with the Employment Allowance, so check whether you qualify. Rates and thresholds change, so always confirm the current figures on GOV.UK before you budget.</p>\n\n<h2>2. Workplace pension</h2>\n<p>Under auto-enrolment, employers must contribute at least <strong>3%</strong> of an eligible employee’s qualifying earnings into a workplace pension. For 2025/26, qualifying earnings are the band between <strong>£6,240 and £50,270</strong> a year. Many employers pay more than the minimum to attract good people.</p>\n\n<h2>3. Recruitment</h2>\n<p>Recruitment agencies typically charge a placement fee based on a percentage of first-year salary. Even if you recruit directly, there are job board fees and, more significantly, the hours you and your team spend writing adverts, screening CVs and interviewing.</p>\n\n<h2>4. Equipment and software</h2>\n<p>A laptop, monitor, headset and phone, plus licences for Microsoft 365 or Google Workspace, your CRM, accounting software and security tools. Most of these are recurring costs, not one-offs.</p>\n\n<h2>5. Office space</h2>\n<p>If the role is office-based, each desk carries a share of rent, business rates, utilities, cleaning and insurance. In London and other major cities, this can be one of the largest costs after salary.</p>\n\n<h2>6. Holiday and absence</h2>\n<p>Full-time employees are entitled to 5.6 weeks of paid holiday a year, including bank holidays. When someone is on leave or off sick, the work either waits or someone else covers it. That cover is a real cost even when it doesn’t appear on an invoice.</p>\n\n<h2>7. Management and admin</h2>\n<p>Payroll, HR paperwork, contracts, appraisals and compliance all take time, whether that’s your own time or an HR provider’s fees.</p>\n\n<h2>A worked example: £35,000 salary</h2>\n<p>Here are just the two statutory costs for an employee on £35,000 a year, using 2025/26 rates:</p>\n<table>\n    <tbody>\n        <tr><td>Salary</td><td>£35,000</td></tr>\n        <tr><td>Employer NI: 15% × (£35,000 − £5,000)</td><td>£4,500</td></tr>\n        <tr><td>Pension (3% minimum): 3% × (£35,000 − £6,240)</td><td>£863</td></tr>\n        <tr><td><strong>Total before any other costs</strong></td><td><strong>£40,363 (about £3,364 a month)</strong></td></tr>\n    </tbody>\n</table>\n<p>That’s more than £5,000 a year on top of the salary before you’ve paid for recruitment, a laptop, a desk, software or holiday cover. Add those, and the true annual cost of a £35,000 hire is often well over £45,000.</p>\n<p>You can try your own numbers with the cost calculator on our <a href=\"/#calc\">home page</a>.</p>\n\n<h2>How offshore staffing changes the maths</h2>\n<p>With Sourcewise, you pay one fixed monthly fee that covers the professional’s salary, payroll, HR, a managed laptop, office space and IT security. There’s no placement fee, no deposit and no UK employer NI or pension to pay, because the professional is employed by Sourcewise in India.</p>\n<p>You still get a dedicated person who works only for you, on UK hours, in your systems. And if they’re not the right fit in the first 30 days, we replace them at no cost.</p>\n<p><a href=\"/#get-started\">Tell us the role</a> and we’ll send you three matching profiles and your monthly price.</p>', '3.jfif', 'Team working at desks in a bright office', 'The True Cost of Hiring an Employee in the UK', 'Employer National Insurance, pension, recruitment, equipment, office space and holiday cover: what a UK hire really costs, with a worked example.', 1, '2026-09-03 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(3, 'How to hire an offshore bookkeeper for your UK business', 'how-to-hire-an-offshore-bookkeeper', 'Finance & Accounting', 'Sourcewise team', 'An experienced offshore bookkeeper can take care of daily bookkeeping, reconciliations and month-end in Xero, QuickBooks or Sage. Here’s what to look for, what to test and how to set them up well.', '<p>Bookkeeping is one of the most popular roles UK businesses fill offshore, and for good reason. The work is rules-based, it happens in cloud software, and it needs to be done consistently every single day. A good bookkeeper who knows UK practice can keep your books clean, free up your finance team and make month-end far less painful.</p>\n\n<h2>What an offshore bookkeeper can handle</h2>\n<ul>\n    <li>Entering and coding purchase and sales invoices</li>\n    <li>Daily bank reconciliations</li>\n    <li>Accounts payable: supplier statements, payment runs for approval</li>\n    <li>Accounts receivable: raising invoices, chasing overdue payments, credit control</li>\n    <li>Expense claims and receipt matching in tools like Dext or Hubdoc</li>\n    <li>Month-end tasks: accruals, prepayments, journals and reports</li>\n    <li>Preparing VAT return workings for review</li>\n    <li>Payroll support and management reporting</li>\n</ul>\n\n<h2>What should stay with your UK accountant</h2>\n<p>An offshore bookkeeper does the preparation. Final sign-off should stay with your accountant or finance lead in the UK. That includes submitting VAT returns to HMRC, signing off year-end accounts and corporation tax returns, and approving payments.</p>\n<p>This split is a strength, not a limitation: your accountant spends their time reviewing and advising rather than keying in data.</p>\n\n<h2>Skills to test for</h2>\n<p>When you interview candidates, look beyond general accounting knowledge. Ask about:</p>\n<ul>\n    <li><strong>Your software.</strong> Hands-on experience with Xero, QuickBooks or Sage, ideally the same one you use. Ask them to describe how they’d handle a bank reconciliation that doesn’t balance.</li>\n    <li><strong>UK specifics.</strong> VAT schemes, Making Tax Digital, UK payroll terms and how UK invoices and credit notes are structured.</li>\n    <li><strong>Accuracy.</strong> A short practical test, such as coding ten sample invoices, tells you more than any CV.</li>\n    <li><strong>Written English.</strong> Credit control and supplier queries mean emailing your customers and suppliers directly.</li>\n</ul>\n<p>At Sourcewise, every candidate on your shortlist has already been screened on role-specific skills tests, English and communication, so your interviews can focus on fit.</p>\n\n<h2>Setting them up for success</h2>\n<h3>Give them their own logins</h3>\n<p>Create a named user in your accounting software with the permissions the role needs, and nothing more. Never share a login. Separate accounts keep an audit trail and make access easy to remove later.</p>\n<h3>Write down your processes</h3>\n<p>Your chart of accounts, coding rules for common suppliers, approval limits and month-end checklist. Even a simple shared document saves weeks of back-and-forth.</p>\n<h3>Start with a review period</h3>\n<p>For the first few weeks, have your accountant review their work closely. Once you’re confident in the quality, move to spot checks.</p>\n<h3>Agree a daily rhythm</h3>\n<p>A short check-in each morning, a shared task list and a clear way to raise queries. Because Sourcewise professionals work UK hours, questions get answered the same day.</p>\n\n<h2>What about data security?</h2>\n<p>Financial data is sensitive, so ask any provider how they protect it. Sourcewise signs a UK GDPR Data Processing Agreement as standard. Every team member signs an NDA and IP assignment, works on a managed company laptop with download and copy controls, and accesses your systems through MFA and VPN.</p>\n\n<h2>Ready to hire?</h2>\n<p>Tell us which software you use and what you need help with. Within five working days you’ll have a shortlist of three bookkeepers to interview, with no placement fee and nothing to sign until you’ve found the right person. <a href=\"/#get-started\">Get started here</a>.</p>', '1.jfif', 'Laptop and notebook on a desk for finance work', 'How to Hire an Offshore Bookkeeper for a UK Business', 'What an offshore bookkeeper can handle, the skills to test for, how to keep sign-off with your accountant, and how to set them up for success.', 1, '2026-10-08 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(4, 'UK GDPR and offshore teams: a practical checklist', 'uk-gdpr-offshore-teams-checklist', 'Security & Compliance', 'Sourcewise team', 'Working with an offshore team doesn’t mean compromising on data protection. Here’s what UK GDPR expects, and the checklist we recommend before anyone outside the UK accesses personal data.', '<p>One of the first questions UK businesses ask about offshore staffing is: “Is this allowed under UK GDPR?” The short answer is yes. UK GDPR doesn’t stop you working with people outside the UK. It sets out how you must protect personal data when you do.</p>\n<p>This checklist covers the main points. It’s general guidance, not legal advice, so speak to your data protection lead or solicitor about your specific situation.</p>\n\n<h2>1. A Data Processing Agreement</h2>\n<p>When another company handles personal data on your behalf, it’s acting as your <strong>processor</strong>, and UK GDPR requires a written contract between you. That contract should cover:</p>\n<ul>\n    <li>What data is processed, why and for how long</li>\n    <li>That the processor only acts on your documented instructions</li>\n    <li>Confidentiality commitments from everyone with access</li>\n    <li>The security measures in place</li>\n    <li>How data is returned or deleted when the contract ends</li>\n    <li>Help with data subject requests and breach notification</li>\n</ul>\n<p><strong>Ask:</strong> does the provider sign a DPA as standard, or do you have to push for one?</p>\n\n<h2>2. A lawful basis for the international transfer</h2>\n<p>Sending personal data, or giving remote access to it, from the UK to another country is a “restricted transfer”. Where the destination country doesn’t have UK adequacy regulations, which is currently the case for India, you need appropriate safeguards. For most businesses that means the ICO’s <strong>International Data Transfer Agreement (IDTA)</strong> or the <strong>UK Addendum</strong> to the EU Standard Contractual Clauses, along with a transfer risk assessment.</p>\n<p><strong>Ask:</strong> which transfer mechanism does the provider use, and is it built into their contract?</p>\n\n<h2>3. Confidentiality and IP from every individual</h2>\n<p>A company-level agreement is important, but the people doing the work should also be personally bound. Every team member should sign a non-disclosure agreement, and an IP assignment so that everything they create for you belongs to you.</p>\n\n<h2>4. Least-privilege access</h2>\n<p>Give each person access to the systems and data they need for their role, and nothing more. In practice:</p>\n<ul>\n    <li>Named user accounts, never shared logins</li>\n    <li>Multi-factor authentication (MFA) on every system</li>\n    <li>Access through a VPN or secure gateway</li>\n    <li>Permissions reviewed regularly and removed promptly when someone leaves</li>\n</ul>\n\n<h2>5. Managed, secured devices</h2>\n<p>Personal laptops are the weak point in many remote setups. Work should be done on company-managed devices with up-to-date security software, disk encryption and controls on downloads, USB storage and copying data out.</p>\n\n<h2>6. Direct employment, not sub-contracting</h2>\n<p>Know exactly who has access to your data. If a provider uses freelancers or sub-contractors, each additional party is another link in the chain. Directly employed staff are covered by the provider’s own policies, training and disciplinary procedures.</p>\n\n<h2>7. A clear breach process</h2>\n<p>Under UK GDPR, a controller must report certain personal data breaches to the ICO within 72 hours of becoming aware of them. You can only meet that deadline if your processor tells you quickly. Make sure your contract sets a firm notification timescale and a named contact.</p>\n\n<h2>How Sourcewise handles this</h2>\n<p>Every point above is standard with Sourcewise:</p>\n<ul>\n    <li>UK GDPR Data Processing Agreement with transfer terms, signed as standard</li>\n    <li>NDA and IP assignment signed by every team member</li>\n    <li>MFA and VPN access to only the systems they need</li>\n    <li>Managed company laptops with download and copy controls</li>\n    <li>A 72-hour breach notice commitment written into your contract</li>\n    <li>No sub-contractors: your team is employed directly by Sourcewise</li>\n</ul>\n<p>Want to see our security documents before you commit? <a href=\"/#get-started\">Get in touch</a> and we’ll share them.</p>', '5.jfif', 'Hands typing on a laptop', 'UK GDPR and Offshore Teams: A Practical Checklist', 'Data processing agreements, international transfers, access controls and breach notification: what to put in place before an offshore team touches personal data.', 1, '2026-11-05 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(5, 'Managing an offshore team: 7 habits that make it work', 'managing-an-offshore-team-habits-that-work', 'Management', 'Sourcewise team', 'The businesses that get the most from offshore professionals aren’t doing anything complicated. They manage them like any other team member, with a few habits that make remote work run smoothly.', '<p>When an offshore hire works brilliantly, it rarely comes down to luck. And when it doesn’t, the cause is usually the same: the new person was treated as a supplier rather than a colleague. Here are seven habits we see in the UK businesses that get the most from their offshore team members.</p>\n\n<h2>1. Onboard them like a UK hire</h2>\n<p>Introduce them to the team, explain how the business makes money, who your key clients are and what good work looks like. Give them the same welcome pack, logins and first-week plan you’d give someone joining your office. The context you give in week one pays back for months.</p>\n\n<h2>2. Hold a short daily check-in</h2>\n<p>Ten or fifteen minutes on a video call at the start of the day. What did you finish yesterday? What are you working on today? Is anything blocking you? It keeps work moving, surfaces questions early and builds the relationship faster than any amount of email.</p>\n<p>Because Sourcewise professionals work UK business hours, this fits naturally into your normal morning.</p>\n\n<h2>3. Make priorities visible</h2>\n<p>Use a shared task board, whether that’s Trello, Asana, Jira, Monday or a simple spreadsheet. When priorities change, change them on the board. A remote team member can’t overhear that the plan changed in a corridor conversation.</p>\n\n<h2>4. Write things down once</h2>\n<p>Every time you explain a process, record it: a short document, a checklist or a screen recording. Over a few weeks you’ll build a playbook that makes your new hire more independent, and makes the next hire even easier to onboard.</p>\n\n<h2>5. Give feedback early and specifically</h2>\n<p>Don’t save it for a quarterly review. If a piece of work isn’t quite right, say so the same day and explain what you expected. Most people, wherever they’re based, would rather be corrected early than find out later that they’ve been doing something wrong for weeks.</p>\n<p>Equally, say when something was done well. Recognition matters just as much to someone working remotely.</p>\n\n<h2>6. Include them in the team</h2>\n<p>Invite them to team meetings, add them to the team chat, include them in announcements and celebrate their wins. People who feel part of the team take ownership. People who feel like an outside resource do what they’re asked and nothing more.</p>\n\n<h2>7. Separate the work from the admin</h2>\n<p>Your job is to direct the work. Payroll, attendance, equipment, IT problems and HR issues shouldn’t land on your desk. That’s the point of working with a staffing partner.</p>\n<p>With Sourcewise, you set priorities and review work. We handle payroll, HR, equipment, attendance and wellbeing, and your account manager is on hand if anything needs fixing.</p>\n\n<h2>One more thing: give it a fair start</h2>\n<p>Any new hire needs a few weeks to get up to speed, wherever they’re based. Judge progress at the end of the first month, not the first week. And if it genuinely isn’t working, Sourcewise replaces them at no cost in the first 30 days.</p>\n<p>Thinking about your first offshore hire? <a href=\"/#how\">See how it works</a> or <a href=\"/#get-started\">tell us about the role</a>.</p>', '6.jfif', 'Team meeting in a glass-walled room', 'Managing an Offshore Team: 7 Habits That Work', 'Practical habits for managing offshore team members: onboarding, daily check-ins, clear priorities, documentation, feedback and treating them as part of the team.', 1, '2026-11-19 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(6, 'From shortlist to first sprint: your first 30 days with an offshore developer', 'first-30-days-with-an-offshore-developer', 'Software Engineering', 'Sourcewise team', 'What actually happens between “we need another developer” and a new team member shipping code? Here’s the timeline, week by week, and how to make the first month count.', '<p>Hiring a developer in the UK can take months: writing the advert, sifting CVs, several interview rounds and then a notice period. Hiring a dedicated offshore developer is much faster, but speed only helps if the person settles in well. Here’s what the process looks like with Sourcewise, and how to make the first month productive.</p>\n\n<h2>Before day one: finding the right person</h2>\n<h3>Discovery call (day 0)</h3>\n<p>A 20-minute call about the role. Be specific: your stack (for example Laravel and Vue, or .NET and React), the kind of work (new features, maintenance, integrations, testing), the tools you use (GitHub, Jira, Slack) and the seniority you need.</p>\n<h3>Role brief (days 1–2)</h3>\n<p>We turn the call into a job specification and agree your fixed monthly price, so there are no surprises later.</p>\n<h3>Shortlist of three (within 5 working days)</h3>\n<p>You receive three candidates who have already passed skills tests, an English assessment and a communication screen.</p>\n<h3>Interview and choose (weeks 1–2)</h3>\n<p>You run the interviews your way. Many teams include a short technical exercise or a pairing session on a realistic problem. Nothing is signed until you’re sure you’ve found the right person.</p>\n\n<h2>Getting ready to start</h2>\n<p>While the start date is being confirmed, prepare the essentials so your new developer isn’t waiting around in week one:</p>\n<ul>\n    <li>Accounts for email, Slack or Teams, GitHub or GitLab, Jira and any cloud consoles they need</li>\n    <li>Repository access with least-privilege permissions; production access can come later</li>\n    <li>A README that gets the project running locally, or a person ready to walk them through it</li>\n    <li>Three or four small, well-defined starter tickets</li>\n</ul>\n<p>Sourcewise provides a managed company laptop, office space and secure MFA and VPN access, so you don’t need to ship hardware or worry about their setup.</p>\n\n<h2>Week one: environment and first commit</h2>\n<p>The goal for week one is simple: get the project running locally and merge a first small change. A bug fix, a copy change or a small test is perfect. It proves the whole path works, from local setup through code review to deployment.</p>\n<p>Pair them with a buddy on your team for the first week. An hour a day of screen sharing answers questions that would otherwise take days by message.</p>\n\n<h2>Weeks two and three: real tickets</h2>\n<p>Move on to genuine backlog items of increasing size. Include them in stand-ups, sprint planning and code reviews, both receiving reviews and giving them. Reviewing others’ code is one of the fastest ways to learn a codebase and its conventions.</p>\n\n<h2>Week four: first full sprint</h2>\n<p>By the end of the first month, your developer should be taking tickets from the sprint like everyone else. Use the retrospective to ask what slowed them down. The answer usually points to a gap in documentation or access that will help every future hire.</p>\n\n<h2>What if it isn’t working?</h2>\n<p>Say so early. Most issues come from unclear expectations and are easily fixed. If the fit really isn’t right, Sourcewise replaces your developer at no cost within the first 30 days. After that, the contract is rolling monthly, so you’re never locked in.</p>\n\n<h2>Ready to add a developer?</h2>\n<p>We place backend, frontend, full-stack, QA and DevOps engineers who join your sprints, your Slack and your code reviews, on UK hours. <a href=\"/#get-started\">Tell us about your stack</a> and see a shortlist within five working days.</p>', '2.jfif', 'Code on a screen', 'Your First 30 Days With an Offshore Developer', 'A week-by-week plan for hiring and onboarding an offshore developer: the discovery call, shortlist, interviews, access, first tickets and first sprint.', 1, '2026-12-03 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(7, 'Offshore customer support for UK businesses: how to get it right', 'hiring-offshore-customer-support-uk', 'Customer Support', 'Sourcewise team', 'Customers don’t care where your support team sits. They care that replies are quick, accurate and sound like you. Here’s how to set up offshore support that does exactly that.', '<p>For many growing UK businesses, customer support is the first job that outgrows the founding team. Emails pile up, live chat goes unanswered at lunchtime and the people who should be selling or building end up clearing tickets. A dedicated offshore support agent can take that load off, as long as you set things up properly.</p>\n\n<h2>Shared call centre or dedicated agent?</h2>\n<p>A traditional outsourced call centre shares agents across many clients, follows its own scripts and works in its own systems. That suits very high-volume, simple enquiries.</p>\n<p>A dedicated agent works only for you. They log into <strong>your</strong> helpdesk, whether that’s Zendesk, Freshdesk, Gorgias or Intercom, learn your products and policies, and reply in your tone of voice. Over time they get to know your regular customers, which a rotating call-centre team rarely does.</p>\n\n<h2>What a dedicated support agent can handle</h2>\n<ul>\n    <li>Email and ticket queues, including first response and follow-ups</li>\n    <li>Live chat during UK business hours</li>\n    <li>Order queries, returns, refunds and delivery chasing</li>\n    <li>Updating customer records and tagging tickets so you can see trends</li>\n    <li>Escalating complex or sensitive cases to the right person on your team</li>\n</ul>\n\n<h2>Five things to prepare before they start</h2>\n<h3>1. A tone-of-voice guide</h3>\n<p>One page is enough: how formal you are, words you use and avoid, and how you sign off. Include three or four real replies you’re proud of.</p>\n<h3>2. Saved replies for common questions</h3>\n<p>Most support queues are dominated by a handful of questions. Write good answers once and your agent can personalise them in seconds.</p>\n<h3>3. Clear escalation rules</h3>\n<p>Decide what they can resolve alone (for example refunds up to a set amount) and what must come to you. Clear limits let them act confidently.</p>\n<h3>4. Access to the right tools</h3>\n<p>Helpdesk, order system, shipping portal and a shared channel for questions. Give access to what the role needs and nothing more.</p>\n<h3>5. A simple way to measure quality</h3>\n<p>Track first response time, resolution time and customer satisfaction from the start, so you can see the improvement and spot problems early.</p>\n\n<h2>Covering UK hours</h2>\n<p>Our professionals work on UK hours, so your customers get replies while they’re awake and your team can talk to your agent in real time. If you need early mornings, evenings or weekend cover, tell us at the start and we’ll build it into the role.</p>\n\n<h2>Protecting customer data</h2>\n<p>Support agents see personal data every day, so UK GDPR matters. Every Sourcewise professional signs an NDA, works on a managed company device with MFA and VPN access, and is covered by a data processing agreement with your business as standard.</p>\n\n<h2>Ready to free up your inbox?</h2>\n<p>Tell us your helpdesk, your typical volume and the hours you need covered. <a href=\"/#get-started\">Share your requirements</a> and we’ll send you matching profiles to interview.</p>', '10.jfif', 'Two colleagues talking at a table in a bright office', 'Offshore Customer Support for UK Businesses: A Practical Guide', 'How to hire a dedicated offshore customer support agent who answers in your brand’s voice, inside your helpdesk, on UK hours.', 1, '2026-12-08 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(8, '10 tasks an offshore virtual assistant can take off your plate', 'what-an-offshore-virtual-assistant-can-do', 'Operations & Admin', 'Sourcewise team', 'If you’re spending your evenings on admin, you’re doing a job you could hand over. Here are ten tasks UK business owners most often give to a dedicated virtual assistant, and how to start.', '<p>Most business owners don’t need another senior hire. They need someone to take the small, repetitive jobs that eat into every day. A dedicated offshore virtual assistant works only for you, on UK hours, inside your own tools. Here are ten tasks they commonly take on.</p>\n\n<h2>1. Inbox management</h2>\n<p>Sorting, filing and flagging email, replying to routine messages and drafting responses for you to approve, so you only see what actually needs you.</p>\n\n<h2>2. Diary and meeting scheduling</h2>\n<p>Booking meetings, handling reschedules, sending reminders and making sure you have the right documents before each call.</p>\n\n<h2>3. Data entry and CRM updates</h2>\n<p>Keeping HubSpot, Pipedrive, Salesforce or your spreadsheets up to date after calls and meetings, so your pipeline data is accurate.</p>\n\n<h2>4. Invoicing and payment chasing</h2>\n<p>Raising invoices from your accounting software, sending polite reminders and keeping a list of what’s overdue. Approval of payments stays with you.</p>\n\n<h2>5. Supplier and procurement admin</h2>\n<p>Requesting quotes, placing routine orders, tracking deliveries and keeping supplier details organised.</p>\n\n<h2>6. HR administration</h2>\n<p>Preparing offer letters from your templates, organising onboarding paperwork, tracking holidays and keeping staff records tidy.</p>\n\n<h2>7. Research</h2>\n<p>Finding suppliers, comparing software, building prospect lists or summarising information before a decision.</p>\n\n<h2>8. Document preparation</h2>\n<p>Formatting proposals, reports and presentations to your brand, and keeping templates up to date.</p>\n\n<h2>9. Travel and event logistics</h2>\n<p>Booking travel, comparing options, arranging venues and keeping everyone informed of the plan.</p>\n\n<h2>10. Process documentation</h2>\n<p>As they learn your business, a good assistant writes down how things are done. That makes your operations easier to hand over and easier to grow.</p>\n\n<h2>How to get started</h2>\n<p>For one week, jot down every task you do that someone else could do with clear instructions. Group them, choose the three that take the most time, and hand those over first. Record short screen-share videos as you do each task once; they make the best training material.</p>\n<p>Give your assistant access only to the systems they need, agree a daily check-in time, and add more responsibility as trust builds. Most owners are surprised how quickly the list grows.</p>\n\n<h2>Find your assistant</h2>\n<p>Sourcewise places dedicated virtual assistants and operations professionals who work exclusively for your business, on UK hours. You interview and choose; we employ, equip and manage them. <a href=\"/#get-started\">Tell us what you need help with</a>.</p>', '8.jfif', 'An empty modern office meeting room with large windows', '10 Tasks an Offshore Virtual Assistant Can Take Off Your Plate', 'Inbox, diary, data entry, invoicing, HR admin and more: the everyday tasks UK business owners hand to a dedicated offshore virtual assistant.', 1, '2026-12-10 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29'),
(9, 'Building an offshore marketing team: what to hand over first', 'offshore-digital-marketing-what-to-hand-over-first', 'Digital Marketing', 'Sourcewise team', 'A dedicated offshore marketer can run your ads, SEO, content and social every day. The trick is choosing the right work to hand over first and measuring what actually brings in leads.', '<p>Many small UK businesses know their marketing could do more but don’t have the time to do it consistently. Agencies can be expensive for day-to-day execution, and freelancers come and go. A dedicated offshore marketer sits in the middle: one person who works only on your brand, every day, under your direction.</p>\n\n<h2>Start with what’s repeatable</h2>\n<p>The best first tasks are regular, measurable and easy to review. Good candidates include:</p>\n<ul>\n    <li><strong>Social media scheduling:</strong> planning and posting from an agreed content calendar</li>\n    <li><strong>SEO basics:</strong> keyword research, on-page fixes, internal links and updating older pages</li>\n    <li><strong>Blog and email production:</strong> drafting articles and newsletters from your briefs for you to approve</li>\n    <li><strong>Paid ads management:</strong> day-to-day monitoring of Google and Meta campaigns within a budget you set</li>\n    <li><strong>Reporting:</strong> a weekly summary of what ran, what it cost and what it produced</li>\n</ul>\n\n<h2>Keep strategy and approvals in-house</h2>\n<p>Your positioning, offers and budget decisions should stay with you or your marketing lead. Your offshore marketer turns that direction into consistent output and tells you what the numbers are saying. This split keeps your brand in your hands while the volume of work leaves your desk.</p>\n\n<h2>Set goals that point at leads</h2>\n<p>Likes and impressions are easy to grow and easy to misread. Agree from the start which numbers matter, for example enquiries from the website, cost per lead from paid ads or organic traffic to key service pages, and build the weekly report around them.</p>\n\n<h2>Give them the right access</h2>\n<p>Your marketer will typically need your website CMS, Google Analytics and Search Console, ad accounts, your email platform and a shared drive of brand assets. Grant access through user accounts rather than shared passwords, so you can see who changed what and remove access cleanly if needed.</p>\n\n<h2>A sensible first month</h2>\n<h3>Week 1</h3>\n<p>Audit what exists: website, analytics, ad accounts, social channels and past content. Agree the goals and the reporting format.</p>\n<h3>Week 2</h3>\n<p>Fix the quick wins from the audit and draft a content calendar for the next month.</p>\n<h3>Weeks 3–4</h3>\n<p>Run the calendar, manage campaigns and deliver the first full weekly reports. Review together and adjust.</p>\n\n<h2>Build your marketing team</h2>\n<p>We place performance marketers, SEO specialists, content writers and social media managers who work in your tools on UK hours. <a href=\"/#get-started\">Tell us about your goals</a> and interview matching profiles.</p>', '14.jfif', 'A laptop with a calendar on a wooden desk next to a cup of tea', 'Building an Offshore Marketing Team: What to Hand Over First', 'Which marketing work to give a dedicated offshore marketer first, how to set clear goals, and how to keep reporting focused on leads.', 1, '2026-12-14 09:00:00', '2026-12-15 12:06:29', '2026-12-15 12:06:29');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('sourcewise-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1796819456),
('sourcewise-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1796819456;', 1796819456),
('sourcewise-cache-458c87913d7c28cf2f3f0114c5bf922b2bb30c6b', 'i:1;', 1797053802),
('sourcewise-cache-458c87913d7c28cf2f3f0114c5bf922b2bb30c6b:timer', 'i:1797053802;', 1797053802),
('sourcewise-cache-home.page', 'a:12:{s:5:\"price\";s:9:\"£[PRICE]\";s:4:\"pics\";a:4:{s:4:\"hero\";s:6:\"9.jfif\";s:7:\"compare\";s:6:\"7.jfif\";s:9:\"guarantee\";s:18:\"1796736316-11.jfif\";s:3:\"cta\";s:18:\"1796736316-10.jfif\";}s:11:\"departments\";a:6:{s:3:\"fin\";a:2:{s:5:\"label\";s:20:\"Finance & Accounting\";s:5:\"roles\";a:8:{i:0;s:10:\"Accountant\";i:1;s:10:\"Bookkeeper\";i:2;s:26:\"Accounts Payable Assistant\";i:3;s:29:\"Accounts Receivable Assistant\";i:4;s:17:\"Credit Controller\";i:5;s:17:\"Payroll Executive\";i:6;s:21:\"Management Accountant\";i:7;s:17:\"Finance Assistant\";}}s:3:\"eng\";a:2:{s:5:\"label\";s:20:\"Software Engineering\";s:5:\"roles\";a:7:{i:0;s:17:\"Backend Developer\";i:1;s:18:\"Frontend Developer\";i:2;s:20:\"Full-Stack Developer\";i:3;s:20:\"Mobile App Developer\";i:4;s:29:\"WordPress / Shopify Developer\";i:5;s:11:\"QA Engineer\";i:6;s:15:\"DevOps Engineer\";}}s:3:\"mkt\";a:2:{s:5:\"label\";s:17:\"Digital Marketing\";s:5:\"roles\";a:7:{i:0;s:14:\"PPC Specialist\";i:1;s:11:\"SEO Analyst\";i:2;s:20:\"Social Media Manager\";i:3;s:14:\"Content Writer\";i:4;s:26:\"Email Marketing Specialist\";i:5;s:16:\"Graphic Designer\";i:6;s:17:\"Marketing Analyst\";}}s:3:\"sup\";a:2:{s:5:\"label\";s:16:\"Customer Support\";s:5:\"roles\";a:5:{i:0;s:22:\"Customer Service Agent\";i:1;s:15:\"Live Chat Agent\";i:2;s:14:\"Helpdesk Agent\";i:3;s:26:\"Order & E-commerce Support\";i:4;s:22:\"Marketplace Specialist\";}}s:3:\"ops\";a:2:{s:5:\"label\";s:18:\"Operations & Admin\";s:5:\"roles\";a:7:{i:0;s:17:\"Virtual Assistant\";i:1;s:19:\"Executive Assistant\";i:2;s:20:\"Office Administrator\";i:3;s:21:\"Data Entry Specialist\";i:4;s:14:\"HR Coordinator\";i:5;s:21:\"Procurement Executive\";i:6;s:17:\"CRM Administrator\";}}s:3:\"prd\";a:2:{s:5:\"label\";s:18:\"Product & Analysis\";s:5:\"roles\";a:4:{i:0;s:15:\"Product Manager\";i:1;s:16:\"Business Analyst\";i:2;s:12:\"Data Analyst\";i:3;s:19:\"Project Coordinator\";}}}s:8:\"services\";a:6:{i:0;a:6:{i:0;s:2:\"01\";i:1;s:20:\"Finance & Accounting\";i:2;s:6:\"1.jfif\";i:3;s:46:\"Laptop and notebook on a desk for finance work\";i:4;s:148:\"Bookkeeping in Xero, QuickBooks and Sage, month-end, reconciliations, management reporting and payroll support. Sign-off stays with your accountant.\";i:5;a:4:{i:0;s:10:\"Bookkeeper\";i:1;s:18:\"Accounts assistant\";i:2;s:21:\"Management accountant\";i:3;s:7:\"Payroll\";}}i:1;a:6:{i:0;s:2:\"02\";i:1;s:20:\"Software Engineering\";i:2;s:6:\"2.jfif\";i:3;s:16:\"Code on a screen\";i:4;s:133:\"Backend, frontend and full-stack developers, QA testers and DevOps engineers who join your sprints, your Slack and your code reviews.\";i:5;a:5:{i:0;s:7:\"Backend\";i:1;s:8:\"Frontend\";i:2;s:10:\"Full-stack\";i:3;s:2:\"QA\";i:4;s:6:\"DevOps\";}}i:2;a:6:{i:0;s:2:\"03\";i:1;s:17:\"Digital Marketing\";i:2;s:6:\"3.jfif\";i:3;s:40:\"Team working at desks in a bright office\";i:4;s:110:\"Performance marketing, SEO, content, social media and analytics specialists who run your campaigns day to day.\";i:5;a:4:{i:0;s:17:\"PPC & paid social\";i:1;s:3:\"SEO\";i:2;s:7:\"Content\";i:3;s:9:\"Analytics\";}}i:3;a:6:{i:0;s:2:\"04\";i:1;s:16:\"Customer Support\";i:2;s:6:\"4.jfif\";i:3;s:30:\"Two colleagues in conversation\";i:4;s:99:\"Email, ticket, live chat and order support handled in your tone of voice, inside your own helpdesk.\";i:5;a:3:{i:0;s:15:\"Email & tickets\";i:1;s:9:\"Live chat\";i:2;s:18:\"E-commerce support\";}}i:4;a:6:{i:0;s:2:\"05\";i:1;s:18:\"Operations & Admin\";i:2;s:6:\"5.jfif\";i:3;s:24:\"Hands typing on a laptop\";i:4;s:101:\"Virtual assistants for inbox and diary, admin, HR coordination, procurement, data entry and IT setup.\";i:5;a:4:{i:0;s:17:\"Virtual assistant\";i:1;s:5:\"Admin\";i:2;s:15:\"HR coordination\";i:3;s:11:\"Procurement\";}}i:5;a:6:{i:0;s:2:\"06\";i:1;s:18:\"Product & Analysis\";i:2;s:6:\"6.jfif\";i:3;s:35:\"Team meeting in a glass-walled room\";i:4;s:109:\"Product managers, business analysts and data analysts who turn goals into roadmaps, requirements and reports.\";i:5;a:3:{i:0;s:15:\"Product manager\";i:1;s:16:\"Business analyst\";i:2;s:12:\"Data analyst\";}}}s:5:\"spots\";a:4:{i:0;a:9:{s:5:\"label\";s:20:\"Finance & Accounting\";s:2:\"h1\";s:24:\"Bookkeeping & month-end.\";s:2:\"h2\";s:21:\"Done in your systems.\";s:4:\"body\";s:159:\"A dedicated bookkeeper or accounts assistant working in Xero, QuickBooks or Sage on UK hours. Your accountant keeps sign-off; we take the volume off your desk.\";s:6:\"checks\";a:4:{i:0;s:50:\"Works in Xero, QuickBooks, Sage or your own system\";i:1;s:52:\"Reconciliations, invoicing, AP/AR and credit control\";i:2;s:44:\"Month-end packs and reports to your template\";i:3;s:55:\"Dedicated to your business, never shared across clients\";}s:3:\"cta\";s:20:\"Get finance profiles\";s:3:\"img\";s:6:\"1.jfif\";s:3:\"alt\";s:29:\"Laptop and notebook on a desk\";s:4:\"tags\";s:44:\"Bookkeeping · AP/AR · Payroll · Reporting\";}i:1;a:9:{s:5:\"label\";s:16:\"Customer Support\";s:2:\"h1\";s:23:\"Support your customers.\";s:2:\"h2\";s:22:\"In your brand\'s voice.\";s:4:\"body\";s:138:\"Dedicated agents answering email, tickets and live chat inside your own helpdesk, trained on your products and policies, working UK hours.\";s:6:\"checks\";a:4:{i:0;s:53:\"Works in Zendesk, Freshdesk, Gorgias or your helpdesk\";i:1;s:52:\"Trained on your products, policies and tone of voice\";i:2;s:47:\"UK hours as standard, extended cover on request\";i:3;s:46:\"Weekly reporting on volumes and response times\";}s:3:\"cta\";s:20:\"Get support profiles\";s:3:\"img\";s:18:\"1796736413-10.jfif\";s:3:\"alt\";s:30:\"Two colleagues in conversation\";s:4:\"tags\";s:39:\"Email · Tickets · Live chat · Orders\";}i:2;a:9:{s:5:\"label\";s:20:\"Software Engineering\";s:2:\"h1\";s:24:\"Ship more, every sprint.\";s:2:\"h2\";s:35:\"With developers who join your team.\";s:4:\"body\";s:127:\"Backend, frontend, QA and DevOps engineers who work in your repositories, attend your stand-ups and follow your code standards.\";s:6:\"checks\";a:4:{i:0;s:44:\"Joins your stand-ups, Slack, Jira and GitHub\";i:1;s:44:\"Backend, frontend, full-stack, QA and DevOps\";i:2;s:40:\"All code and IP assigned to your company\";i:3;s:33:\"Reviews and ships to your process\";}s:3:\"cta\";s:22:\"Get developer profiles\";s:3:\"img\";s:18:\"1796736424-11.jfif\";s:3:\"alt\";s:16:\"Code on a screen\";s:4:\"tags\";s:35:\"Backend · Frontend · QA · DevOps\";}i:3;a:9:{s:5:\"label\";s:18:\"Operations & Admin\";s:2:\"h1\";s:23:\"Inbox, diary and admin.\";s:2:\"h2\";s:15:\"Off your plate.\";s:4:\"body\";s:135:\"Virtual and executive assistants, office administrators and HR coordinators who keep the day-to-day running so you can focus on growth.\";s:6:\"checks\";a:4:{i:0;s:37:\"Inbox, calendar and travel management\";i:1;s:41:\"Data entry, CRM updates and document prep\";i:2;s:43:\"HR coordination, onboarding and procurement\";i:3;s:55:\"Works in Google Workspace, Microsoft 365 and your tools\";}s:3:\"cta\";s:22:\"Get assistant profiles\";s:3:\"img\";s:18:\"1796736435-12.jfif\";s:3:\"alt\";s:24:\"Hands typing on a laptop\";s:4:\"tags\";s:47:\"Virtual assistant · Admin · HR · Procurement\";}}s:5:\"cases\";a:3:{i:0;a:8:{s:5:\"label\";s:18:\"Media & Production\";s:8:\"industry\";s:18:\"Media & production\";s:6:\"client\";s:18:\"Scene Matrix Media\";s:4:\"dept\";s:12:\"[Department]\";s:4:\"lead\";s:36:\"Scene Matrix Media [achieved result]\";s:4:\"rest\";s:68:\"with a dedicated [role] from Sourcewise — [X] months and counting.\";s:3:\"img\";s:6:\"9.jfif\";s:3:\"alt\";s:34:\"A team working together on laptops\";}i:1;a:8:{s:5:\"label\";s:18:\"Drone & Geospatial\";s:8:\"industry\";s:20:\"Drone-based services\";s:6:\"client\";s:10:\"Vyom Vista\";s:4:\"dept\";s:12:\"[Department]\";s:4:\"lead\";s:28:\"Vyom Vista [achieved result]\";s:4:\"rest\";s:52:\"after adding [X] dedicated [roles] working UK hours.\";s:3:\"img\";s:18:\"1796737203-13.jfif\";s:3:\"alt\";s:35:\"Team meeting in a glass-walled room\";}i:2;a:8:{s:5:\"label\";s:10:\"Accounting\";s:8:\"industry\";s:10:\"Accounting\";s:6:\"client\";s:15:\"NC Simple Books\";s:4:\"dept\";s:20:\"Finance & Accounting\";s:4:\"lead\";s:33:\"NC Simple Books [achieved result]\";s:4:\"rest\";s:75:\"with a dedicated [bookkeeping / accounts] team — [X] months and counting.\";s:3:\"img\";s:18:\"1796737214-14.jfif\";s:3:\"alt\";s:29:\"Laptop and notebook on a desk\";}}s:5:\"steps\";a:5:{i:0;a:4:{i:0;s:2:\"01\";i:1;s:5:\"Day 0\";i:2;s:14:\"Discovery call\";i:3;s:48:\"20 minutes on the role, skills, hours and tools.\";}i:1;a:4:{i:0;s:2:\"02\";i:1;s:9:\"Day 1–2\";i:2;s:10:\"Role brief\";i:3;s:51:\"We agree the job spec and your fixed monthly price.\";}i:2;a:4:{i:0;s:2:\"03\";i:1;s:13:\"Within 5 days\";i:2;s:14:\"Shortlist of 3\";i:3;s:56:\"Pre-screened on skills tests, English and communication.\";}i:3;a:4:{i:0;s:2:\"04\";i:1;s:10:\"Week 1–2\";i:2;s:18:\"Interview & choose\";i:3;s:60:\"You run the interviews. Nothing is signed until you\'re sure.\";}i:4;a:4:{i:0;s:2:\"05\";i:1;s:10:\"Week 3–4\";i:2;s:7:\"Go live\";i:3;s:69:\"They start in your systems. We handle payroll, laptop, office and HR.\";}}s:10:\"guarantees\";a:4:{i:0;a:3:{i:0;s:3:\"£0\";i:1;s:24:\"Interview before you pay\";i:2;s:52:\"No placement fee, no deposit. Meet candidates first.\";}i:1;a:3:{i:0;s:7:\"30 days\";i:1;s:16:\"Free replacement\";i:2;s:46:\"Not the right fit? We replace them at no cost.\";}i:2;a:3:{i:0;s:7:\"Monthly\";i:1;s:16:\"Rolling contract\";i:2;s:51:\"No long-term lock-in. Scale up or down with notice.\";}i:3;a:3:{i:0;s:6:\"£ GBP\";i:1;s:14:\"One UK invoice\";i:2;s:55:\"Billed in sterling by our UK company. No currency risk.\";}}s:4:\"faqs\";a:8:{i:0;a:2:{i:0;s:20:\"Is this outsourcing?\";i:1;s:177:\"No. Outsourcing hands a task to a shared team. With Sourcewise you get a named professional who works only for you, in your systems, and you direct their work like any employee.\";}i:1;a:2:{i:0;s:25:\"Which roles can you fill?\";i:1;s:165:\"Finance and accounting, software engineering, digital marketing, customer support, operations and admin, and product and analysis. If your role isn\'t listed, ask us.\";}i:2;a:2:{i:0;s:28:\"Who manages them day to day?\";i:1;s:178:\"You set their priorities and review their work. Sourcewise handles payroll, HR, equipment, attendance and wellbeing, and your account manager is on hand if anything needs fixing.\";}i:3;a:2:{i:0;s:24:\"What hours do they work?\";i:1;s:123:\"UK business hours as standard, so they\'re online for your meetings, messages and deadlines. Extended cover can be arranged.\";}i:4;a:2:{i:0;s:28:\"What if it doesn\'t work out?\";i:1;s:123:\"In the first 30 days we replace them free of charge. After that the contract is rolling monthly, so you\'re never locked in.\";}i:5;a:2:{i:0;s:13:\"How do I pay?\";i:1;s:111:\"One monthly invoice in pounds sterling from our UK company, covering salary, payroll, equipment, office and HR.\";}i:6;a:2:{i:0;s:27:\"How is my data kept secure?\";i:1;s:135:\"A UK GDPR Data Processing Agreement, individual NDAs, MFA and VPN access, managed devices and a 72-hour breach notification commitment.\";}i:7;a:2:{i:0;s:27:\"How fast can someone start?\";i:1;s:128:\"You\'ll see a shortlist within 5 working days. Most professionals start within 3–4 weeks, depending on your interview schedule.\";}}s:4:\"rows\";a:7:{i:0;a:5:{i:0;s:12:\"Monthly cost\";i:1;s:20:\"Fixed, all-inclusive\";i:2;b:0;i:3;s:25:\"Salary + 15% NI + pension\";i:4;s:14:\"Hourly, varies\";}i:1;a:5:{i:0;s:16:\"Dedicated to you\";i:1;s:24:\"✓ Full-time, exclusive\";i:2;b:1;i:3;s:3:\"✓\";i:4;s:12:\"Often shared\";}i:2;a:5:{i:0;s:22:\"You interview & choose\";i:1;s:3:\"✓\";i:2;b:1;i:3;s:3:\"✓\";i:4;s:3:\"✓\";}i:3;a:5:{i:0;s:23:\"Payroll, HR & equipment\";i:1;s:17:\"✓ Handled by us\";i:2;b:1;i:3;s:10:\"You manage\";i:4;s:10:\"You manage\";}i:4;a:5:{i:0;s:22:\"If it doesn\'t work out\";i:1;s:25:\"Free replacement, 30 days\";i:2;b:1;i:3;s:14:\"Restart hiring\";i:4;s:14:\"Restart search\";}i:5;a:5:{i:0;s:10:\"Commitment\";i:1;s:15:\"Rolling monthly\";i:2;b:0;i:3;s:19:\"Employment contract\";i:4;s:11:\"Per project\";}i:6;a:5:{i:0;s:22:\"UK GDPR data agreement\";i:1;s:15:\"✓ As standard\";i:2;b:1;i:3;s:10:\"Not needed\";i:4;s:6:\"Varies\";}}s:3:\"sec\";a:6:{i:0;a:3:{i:0;s:25:\"Data Processing Agreement\";i:1;s:43:\"UK GDPR transfer terms, signed as standard.\";i:2;s:214:\"<path d=\"M12 2l8 3v6c0 5-3.4 9.4-8 11-4.6-1.6-8-6-8-11V5z\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8.5 12l2.4 2.3 4.6-4.6\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>\";}i:1;a:3:{i:0;s:19:\"NDA & IP assignment\";i:1;s:53:\"Signed by every team member. All work belongs to you.\";i:2;s:188:\"<rect x=\"5\" y=\"3\" width=\"14\" height=\"18\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M9 8h6M9 12h6M9 16h3\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>\";}i:2;a:3:{i:0;s:16:\"MFA & VPN access\";i:1;s:53:\"Least-privilege access to only the systems they need.\";i:2;s:179:\"<rect x=\"4\" y=\"10\" width=\"16\" height=\"11\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8 10V7a4 4 0 018 0v3\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/>\";}i:3;a:3:{i:0;s:15:\"Managed devices\";i:1;s:48:\"Company laptops with download and copy controls.\";i:2;s:183:\"<rect x=\"3\" y=\"4\" width=\"18\" height=\"12\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8 20h8M12 16v4\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>\";}i:4;a:3:{i:0;s:21:\"72-hour breach notice\";i:1;s:49:\"Written into your contract, in line with UK GDPR.\";i:2;s:173:\"<circle cx=\"12\" cy=\"12\" r=\"9\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M12 7v5l3 2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>\";}i:5;a:3:{i:0;s:17:\"Directly employed\";i:1;s:56:\"No sub-contractors. Your team is employed by Sourcewise.\";i:2;s:210:\"<circle cx=\"9\" cy=\"8\" r=\"3.5\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M3 20c.8-3.4 3.2-5 6-5s5.2 1.6 6 5M16 11l2 2 4-4\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>\";}}s:6:\"quotes\";a:2:{i:0;a:3:{i:0;s:102:\"[Client quote — how quickly the hire started, quality of work and communication. Awaiting approval.]\";i:1;s:10:\"Sian Evans\";i:2;s:15:\"HR · [Company]\";}i:1;a:3:{i:0;s:70:\"[Client quote from a finance or operations client. Awaiting approval.]\";i:1;s:6:\"[Name]\";i:2;s:26:\"[Title] · NC Simple Books\";}}}', 1796804678),
('sourcewise-cache-site_settings', 'a:31:{s:10:\"address_in\";s:43:\"A3/401 Ganga Pavilion, Mundhwa\r\nPune 411036\";s:10:\"address_uk\";s:40:\"5 Parr Road, Stanmore\r\nMiddlesex HA7 1NP\";s:12:\"calendly_url\";s:21:\"https://calendly.com/\";s:10:\"company_no\";s:8:\"15942746\";s:5:\"email\";s:28:\"info@sourcewisesolutions.com\";s:9:\"font_body\";s:13:\"Source Sans 3\";s:12:\"font_heading\";s:14:\"Libre Franklin\";s:5:\"ga_id\";s:0:\"\";s:19:\"google_verification\";s:0:\"\";s:5:\"gstin\";s:15:\"27ABPCS2569B1Z3\";s:11:\"img_compare\";s:6:\"7.jfif\";s:7:\"img_cta\";s:18:\"1796736316-10.jfif\";s:11:\"img_favicon\";s:0:\"\";s:13:\"img_guarantee\";s:18:\"1796736316-11.jfif\";s:8:\"img_hero\";s:6:\"9.jfif\";s:8:\"img_logo\";s:0:\"\";s:6:\"img_og\";s:0:\"\";s:14:\"lead_autoreply\";s:1:\"1\";s:17:\"lead_notify_email\";s:28:\"info@sourcewisesolutions.com\";s:12:\"linkedin_url\";s:58:\"https://www.linkedin.com/company/sourcewise-tech-solutions\";s:5:\"phone\";s:13:\"020 8952 8810\";s:10:\"phone_intl\";s:16:\"+44 20 8952 8810\";s:5:\"price\";s:9:\"£[PRICE]\";s:15:\"search_indexing\";s:1:\"1\";s:15:\"seo_description\";s:191:\"Dedicated offshore professionals for UK businesses: accountants, developers, marketers, support agents and admin staff on UK hours. You interview and choose. We employ, equip and manage them.\";s:9:\"seo_title\";s:58:\"Sourcewise | Dedicated Offshore Staffing for UK Businesses\";s:9:\"show_call\";s:1:\"1\";s:13:\"show_whatsapp\";s:1:\"1\";s:9:\"site_name\";s:10:\"Sourcewise\";s:8:\"whatsapp\";s:16:\"+44 20 8952 8810\";s:16:\"whatsapp_message\";s:79:\"Hi Sourcewise, I would like to know more about hiring a dedicated professional.\";}', 2112179130);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `case_studies`
--

CREATE TABLE `case_studies` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `label` varchar(100) NOT NULL,
  `industry` varchar(100) NOT NULL,
  `client` varchar(100) NOT NULL,
  `dept` varchar(100) NOT NULL,
  `lead` varchar(200) NOT NULL,
  `rest` varchar(300) NOT NULL,
  `image` varchar(100) NOT NULL,
  `alt` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `case_studies`
--

INSERT INTO `case_studies` (`id`, `sort`, `is_active`, `label`, `industry`, `client`, `dept`, `lead`, `rest`, `image`, `alt`) VALUES
(1, 0, 1, 'Media & Production', 'Media & production', 'Scene Matrix Media', '[Department]', 'Scene Matrix Media [achieved result]', 'Sourcewise supported our UK technology resourcing through 2025 and into 2026. They understood our business, technical needs and culture, and introduced high-quality professionals who fit. Responsive, flexible and proactive throughout. We\'d confidently recommend them as a trusted partner.', '9.jfif', 'A team working together on laptops'),
(2, 0, 1, 'Drone & Geospatial', 'Drone-based services', 'Vyom Vista', '[Department]', 'Vyom Vista [achieved result]', 'after adding [X] dedicated [roles] working UK hours.', '1796737203-13.jfif', 'Team meeting in a glass-walled room'),
(3, 0, 1, 'Accounting', 'Accounting', 'NC Simple Books', 'Finance & Accounting', 'NC Simple Books [achieved result]', 'with a dedicated [bookkeeping / accounts] team — [X] months and counting.', '1796737214-14.jfif', 'Laptop and notebook on a desk');

-- --------------------------------------------------------

--
-- Table structure for table `comparison_rows`
--

CREATE TABLE `comparison_rows` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `label` varchar(100) NOT NULL,
  `us` varchar(100) NOT NULL,
  `is_ok` tinyint(1) NOT NULL DEFAULT 0,
  `inhouse` varchar(100) NOT NULL,
  `freelancer` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `comparison_rows`
--

INSERT INTO `comparison_rows` (`id`, `sort`, `label`, `us`, `is_ok`, `inhouse`, `freelancer`) VALUES
(1, 0, 'Monthly cost', 'Fixed, all-inclusive', 0, 'Salary + 15% NI + pension', 'Hourly, varies'),
(2, 0, 'Dedicated to you', '✓ Full-time, exclusive', 1, '✓', 'Often shared'),
(3, 0, 'You interview & choose', '✓', 1, '✓', '✓'),
(4, 0, 'Payroll, HR & equipment', '✓ Handled by us', 1, 'You manage', 'You manage'),
(5, 0, 'If it doesn\'t work out', 'Free replacement, 30 days', 1, 'Restart hiring', 'Restart search'),
(6, 0, 'Commitment', 'Rolling monthly', 0, 'Employment contract', 'Per project'),
(7, 0, 'UK GDPR data agreement', '✓ As standard', 1, 'Not needed', 'Varies');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(10) NOT NULL,
  `label` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `slug`, `label`) VALUES
(1, 'fin', 'Finance & Accounting'),
(2, 'eng', 'Software Engineering'),
(3, 'mkt', 'Digital Marketing'),
(4, 'sup', 'Customer Support'),
(5, 'ops', 'Operations & Admin'),
(6, 'prd', 'Product & Analysis');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `question` varchar(200) NOT NULL,
  `answer` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `sort`, `is_active`, `question`, `answer`) VALUES
(1, 0, 1, 'Is this outsourcing?', 'No. Outsourcing hands a task to a shared team. With Sourcewise you get a named professional who works only for you, in your systems, and you direct their work like any employee.'),
(2, 0, 1, 'Which roles can you fill?', 'Finance and accounting, software engineering, digital marketing, customer support, operations and admin, and product and analysis. If your role isn\'t listed, ask us.'),
(3, 0, 1, 'Who manages them day to day?', 'You set their priorities and review their work. Sourcewise handles payroll, HR, equipment, attendance and wellbeing, and your account manager is on hand if anything needs fixing.'),
(4, 0, 1, 'What hours do they work?', 'UK business hours as standard, so they\'re online for your meetings, messages and deadlines. Extended cover can be arranged.'),
(5, 0, 1, 'What if it doesn\'t work out?', 'In the first 30 days we replace them free of charge. After that the contract is rolling monthly, so you\'re never locked in.'),
(6, 0, 1, 'How do I pay?', 'One monthly invoice in pounds sterling from our UK company, covering salary, payroll, equipment, office and HR.'),
(7, 0, 1, 'How is my data kept secure?', 'A UK GDPR Data Processing Agreement, individual NDAs, MFA and VPN access, managed devices and a 72-hour breach notification commitment.'),
(8, 0, 1, 'How fast can someone start?', 'You\'ll see a shortlist within 5 working days. Most professionals start within 3–4 weeks, depending on your interview schedule.');

-- --------------------------------------------------------

--
-- Table structure for table `guarantees`
--

CREATE TABLE `guarantees` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `big` varchar(30) NOT NULL,
  `title` varchar(100) NOT NULL,
  `text` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `guarantees`
--

INSERT INTO `guarantees` (`id`, `sort`, `big`, `title`, `text`) VALUES
(1, 0, '£0', 'Interview before you pay', 'No placement fee, no deposit. Meet candidates first.'),
(2, 0, '30 days', 'Free replacement', 'Not the right fit? We replace them at no cost.'),
(3, 0, 'Monthly', 'Rolling contract', 'No long-term lock-in. Scale up or down with notice.'),
(4, 0, '£ GBP', 'One UK invoice', 'Billed in sterling by our UK company. No currency risk.');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `leads`
--

CREATE TABLE `leads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(40) DEFAULT NULL,
  `company` varchar(150) DEFAULT NULL,
  `role` varchar(120) NOT NULL,
  `team_size` varchar(10) NOT NULL,
  `message` text DEFAULT NULL,
  `page_url` varchar(500) DEFAULT NULL,
  `referrer` varchar(500) DEFAULT NULL,
  `utm_source` varchar(100) DEFAULT NULL,
  `utm_medium` varchar(100) DEFAULT NULL,
  `utm_campaign` varchar(150) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'new',
  `notes` text DEFAULT NULL,
  `emailed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leads`
--

INSERT INTO `leads` (`id`, `name`, `email`, `phone`, `company`, `role`, `team_size`, `message`, `page_url`, `referrer`, `utm_source`, `utm_medium`, `utm_campaign`, `ip`, `user_agent`, `status`, `notes`, `emailed_at`, `created_at`, `updated_at`) VALUES
(1, 'test1', 'iamevil199@gmail.com', '8856263521', NULL, 'Frontend Developer', '2-5', NULL, 'https://peppy-limegreen-skunk-34.hostingersite.com/', NULL, NULL, NULL, NULL, '171.61.170.82', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'contacted', 'we are contacting him', '2026-12-09 12:29:56', '2026-12-09 12:29:56', '2026-12-09 12:30:35');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_09_000000_create_blogs_table', 2),
(5, '2026_12_09_100000_create_leads_table', 2),
(6, '2026_12_12_000000_create_success_stories_table', 3),
(7, '2026_12_15_000000_update_homepage_content_from_optimisation_brief', 4),
(8, '2026_12_15_010000_import_success_stories_from_live_site', 4),
(9, '2026_12_16_000000_add_easync_testimonial', 5);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `department_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `department_id`, `name`) VALUES
(1, 1, 'Accountant'),
(2, 1, 'Bookkeeper'),
(3, 1, 'Accounts Payable Assistant'),
(4, 1, 'Accounts Receivable Assistant'),
(5, 1, 'Credit Controller'),
(6, 1, 'Payroll Executive'),
(7, 1, 'Management Accountant'),
(8, 1, 'Finance Assistant'),
(9, 2, 'Backend Developer'),
(10, 2, 'Frontend Developer'),
(11, 2, 'Full-Stack Developer'),
(12, 2, 'Mobile App Developer'),
(13, 2, 'WordPress / Shopify Developer'),
(14, 2, 'QA Engineer'),
(15, 2, 'DevOps Engineer'),
(16, 3, 'PPC Specialist'),
(17, 3, 'SEO Analyst'),
(18, 3, 'Social Media Manager'),
(19, 3, 'Content Writer'),
(20, 3, 'Email Marketing Specialist'),
(21, 3, 'Graphic Designer'),
(22, 3, 'Marketing Analyst'),
(23, 4, 'Customer Service Agent'),
(24, 4, 'Live Chat Agent'),
(25, 4, 'Helpdesk Agent'),
(26, 4, 'Order & E-commerce Support'),
(27, 4, 'Marketplace Specialist'),
(28, 5, 'Virtual Assistant'),
(29, 5, 'Executive Assistant'),
(30, 5, 'Office Administrator'),
(31, 5, 'Data Entry Specialist'),
(32, 5, 'HR Coordinator'),
(33, 5, 'Procurement Executive'),
(34, 5, 'CRM Administrator'),
(35, 6, 'Product Manager'),
(36, 6, 'Business Analyst'),
(37, 6, 'Data Analyst'),
(38, 6, 'Project Coordinator');

-- --------------------------------------------------------

--
-- Table structure for table `security_items`
--

CREATE TABLE `security_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `title` varchar(100) NOT NULL,
  `text` varchar(300) NOT NULL,
  `icon` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `security_items`
--

INSERT INTO `security_items` (`id`, `sort`, `title`, `text`, `icon`) VALUES
(1, 0, 'Data Processing Agreement', 'UK GDPR transfer terms, signed as standard.', '<path d=\"M12 2l8 3v6c0 5-3.4 9.4-8 11-4.6-1.6-8-6-8-11V5z\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8.5 12l2.4 2.3 4.6-4.6\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>'),
(2, 0, 'NDA & IP assignment', 'Signed by every team member. All work belongs to you.', '<rect x=\"5\" y=\"3\" width=\"14\" height=\"18\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M9 8h6M9 12h6M9 16h3\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>'),
(3, 0, 'MFA & VPN access', 'Least-privilege access to only the systems they need.', '<rect x=\"4\" y=\"10\" width=\"16\" height=\"11\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8 10V7a4 4 0 018 0v3\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/>'),
(4, 0, 'Managed devices', 'Company laptops with download and copy controls.', '<rect x=\"3\" y=\"4\" width=\"18\" height=\"12\" rx=\"2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M8 20h8M12 16v4\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>'),
(5, 0, '72-hour breach notice', 'Written into your contract, in line with UK GDPR.', '<circle cx=\"12\" cy=\"12\" r=\"9\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M12 7v5l3 2\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>'),
(6, 0, 'Directly employed', 'No sub-contractors. Your team is employed by Sourcewise.', '<circle cx=\"9\" cy=\"8\" r=\"3.5\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\"/><path d=\"M3 20c.8-3.4 3.2-5 6-5s5.2 1.6 6 5M16 11l2 2 4-4\" fill=\"none\" stroke=\"#C4520A\" stroke-width=\"1.5\" stroke-linecap=\"round\"/>');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `num` varchar(5) NOT NULL,
  `title` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `alt` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `tags` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`tags`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `sort`, `is_active`, `num`, `title`, `image`, `alt`, `description`, `tags`) VALUES
(1, 2, 1, '02', 'Finance & Accounting', '1797397761-finance.png', 'Laptop and notebook on a desk for finance work', 'Bookkeepers and accounts staff who know Xero, QuickBooks and Sage inside out. Month-end on time, every time. Sign-off stays with your accountant.', '[\"Bookkeeper\",\"Accounts assistant\",\"Management accountant\",\"Payroll\"]'),
(2, 1, 1, '01', 'Software Engineering', '1797397751-engineering.png', 'Code on a screen', 'Developers, testers and DevOps engineers who work in your sprints, your Slack and your codebase. Just like an in-house hire, without the London salary.', '[\"Backend\",\"Frontend\",\"Full-stack\",\"QA\",\"DevOps\"]'),
(3, 3, 1, '03', 'Digital Marketing', '3.jfif', 'Team working at desks in a bright office', 'Marketers who run your ads, SEO, content and social media every day, and report on what\'s actually bringing in leads.', '[\"PPC & paid social\",\"SEO\",\"Content\",\"Analytics\"]'),
(4, 4, 1, '04', 'Customer Support', '4.jfif', 'Two colleagues in conversation', 'Support agents who answer emails, tickets and live chats in your brand\'s voice, inside your own helpdesk, on UK hours.', '[\"Email & tickets\",\"Live chat\",\"E-commerce support\"]'),
(5, 5, 1, '05', 'Operations & Admin', '1797397772-Admin.png', 'Hands typing on a laptop', 'Assistants who take inbox, diary, data entry, HR admin and procurement off your plate, so you get your week back.', '[\"Virtual assistant\",\"Admin\",\"HR coordination\",\"Procurement\"]'),
(6, 6, 1, '06', 'Product & Analysis', '6.jfif', 'Team meeting in a glass-walled room', 'Product managers and analysts who turn your goals into clear roadmaps, sharp requirements and reports you can act on.', '[\"Product manager\",\"Business analyst\",\"Data analyst\"]');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('4vX8cmgo7ixRyWZZgk4izVJk2NqmuF70Nsf5b0OL', NULL, '150.242.86.187', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJpVWp0bzIwZFNRcVVRcHJ3RXJJMWQycXltOTBGbFNpWDlBRGFqQXZPIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797451178),
('6mqz9LsHZxnHBIdExl5b3kCXGpEpGp85bImrjal2', NULL, '106.221.233.20', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiIySlBDUXo4aDB6SnV1bG1seXhqbFRpQkp1V1BPeXM1dXZieDlubFg3IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797496176),
('Bzti2z6IOMbZH7vVyih40uGgSKlPnsjASvPeFrPF', NULL, '148.252.128.19', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJmbEpCc3Z2NEhaTG9Yb1ZLUFJJZGtNcEJ2SUV4aVRNcFJSMGtJQ0FjIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797490862),
('dgruWm9DwVlPFgzweBFVapZTxwVCkOyByy0xced5', NULL, '103.253.174.23', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.2 Mobile/15E148 Safari/604.1', 'eyJfdG9rZW4iOiJHbkFQeXhualE3ZjhiOFdEdHZ4VGxqcGRxTFlHQkJ4WFZYT1kwYUtmIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797606960),
('DYMQLL4HWiE6VTCpcyqOgaJEAzIR9ruyuc7KvOEl', NULL, '150.242.86.187', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ3ZlpNTlcwcHd0UmhxNGlTUUlCOU1JRldQTmRxSUo3dHdxZEl6V1lMIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797417046),
('G5At5DZqUWulMFE6rd5bGw1TQzML3Kvb3gexm2qV', NULL, '2600:1900:0:3f04::201', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5bnVuNEdPNVFoalVDbERBUjlWRFBHc0g2TU1IbkdJbVRWSVFGenVQIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb20iLCJyb3V0ZSI6ImhvbWUifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1797490897),
('HSoUfx1kJm8Jxm8seonxmgnvw2gtPjAxY7OlUSR9', NULL, '2a02:4780:a:5e16::1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 HostingerSelfie/3', 'eyJfdG9rZW4iOiJkeTM2Y3l6aXc4M0s4MjFmY1VrYnhjN2V3N2JVelNRVnFxdDRxOHQ5IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHBzOlwvXC9wZXBweS1saW1lZ3JlZW4tc2t1bmstMzQuaG9zdGluZ2Vyc2l0ZS5jb21cLz9MU0NXUF9DVFJMPWJlZm9yZV9vcHRtJm5vY2FjaGU9MTc5NzQyMTc3NiIsInJvdXRlIjoiaG9tZSJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1797421777),
('ozXdkWTSpQvs8wvV9yrq0B72Z4suRqjVVMpyFlzo', NULL, '2409:4090:203f:ae0b:202e:ff04:1b7:ad31', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJjWlcwRlBGck15VDM5OENNM3hNbjBOMUhjTmw3dHBRMHhmSktQcDRKIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cHM6XC9cL3BlcHB5LWxpbWVncmVlbi1za3Vuay0zNC5ob3N0aW5nZXJzaXRlLmNvbSIsInJvdXRlIjoiaG9tZSJ9fQ==', 1797426268);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `key` varchar(50) NOT NULL,
  `value` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`key`, `value`) VALUES
('address_in', 'A3/401 Ganga Pavilion, Mundhwa\r\nPune 411036'),
('address_uk', '5 Parr Road, Stanmore\r\nMiddlesex HA7 1NP'),
('calendly_url', 'https://calendly.com/'),
('company_no', '15942746'),
('email', 'info@sourcewisesolutions.com'),
('font_body', 'Source Sans 3'),
('font_heading', 'Libre Franklin'),
('ga_id', ''),
('google_verification', ''),
('gstin', '27ABPCS2569B1Z3'),
('img_compare', '7.jfif'),
('img_cta', '1796736316-10.jfif'),
('img_favicon', ''),
('img_guarantee', '1796736316-11.jfif'),
('img_hero', '9.jfif'),
('img_logo', ''),
('img_og', ''),
('lead_autoreply', '1'),
('lead_notify_email', 'info@sourcewisesolutions.com'),
('linkedin_url', 'https://www.linkedin.com/company/sourcewise-tech-solutions'),
('phone', '020 8952 8810'),
('phone_intl', '+44 20 8952 8810'),
('price', '£[PRICE]'),
('search_indexing', '1'),
('seo_description', 'Dedicated offshore professionals for UK businesses: accountants, developers, marketers, support agents and admin staff on UK hours. You interview and choose. We employ, equip and manage them.'),
('seo_title', 'Sourcewise | Dedicated Offshore Staffing for UK Businesses'),
('show_call', '1'),
('show_whatsapp', '1'),
('site_name', 'Sourcewise'),
('whatsapp', '+44 20 8952 8810'),
('whatsapp_message', 'Hi Sourcewise, I would like to know more about hiring a dedicated professional.');

-- --------------------------------------------------------

--
-- Table structure for table `spotlights`
--

CREATE TABLE `spotlights` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `label` varchar(100) NOT NULL,
  `h1` varchar(150) NOT NULL,
  `h2` varchar(150) NOT NULL,
  `body` text NOT NULL,
  `checks` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`checks`)),
  `cta` varchar(100) NOT NULL,
  `image` varchar(100) NOT NULL,
  `alt` varchar(200) NOT NULL,
  `tags` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `spotlights`
--

INSERT INTO `spotlights` (`id`, `sort`, `is_active`, `label`, `h1`, `h2`, `body`, `checks`, `cta`, `image`, `alt`, `tags`) VALUES
(1, 1, 1, 'Finance & Accounting', 'Bookkeeping & month-end.', 'Done in your systems.', 'A dedicated bookkeeper or accounts assistant working in Xero, QuickBooks or Sage on UK hours. Your accountant keeps sign-off; we take the volume off your desk.', '[\"Works in Xero, QuickBooks, Sage or your own system\",\"Reconciliations, invoicing, AP/AR and credit control\",\"Month-end packs and reports to your template\",\"Dedicated to your business, never shared across clients\"]', 'Find Your Professional', '1.jfif', 'Laptop and notebook on a desk', 'Bookkeeping · AP/AR · Payroll · Reporting'),
(2, 2, 1, 'Customer Support', 'Support your customers.', 'In your brand\'s voice.', 'Dedicated agents answering email, tickets and live chat inside your own helpdesk, trained on your products and policies, working UK hours.', '[\"Works in Zendesk, Freshdesk, Gorgias or your helpdesk\",\"Trained on your products, policies and tone of voice\",\"UK hours as standard, extended cover on request\",\"Weekly reporting on volumes and response times\"]', 'Find Your Professional', '1796736413-10.jfif', 'Two colleagues in conversation', 'Email · Tickets · Live chat · Orders'),
(3, 3, 1, 'Software Engineering', 'Ship more, every sprint.', 'With developers who join your team.', 'Backend, frontend, QA and DevOps engineers who work in your repositories, attend your stand-ups and follow your code standards.', '[\"Joins your stand-ups, Slack, Jira and GitHub\",\"Backend, frontend, full-stack, QA and DevOps\",\"All code and IP assigned to your company\",\"Reviews and ships to your process\"]', 'Find Your Professional', '1796736424-11.jfif', 'Code on a screen', 'Backend · Frontend · QA · DevOps'),
(4, 4, 1, 'Operations & Admin', 'Inbox, diary and admin.', 'Off your plate.', 'Virtual and executive assistants, office administrators and HR coordinators who keep the day-to-day running so you can focus on growth.', '[\"Inbox, calendar and travel management\",\"Data entry, CRM updates and document prep\",\"HR coordination, onboarding and procurement\",\"Works in Google Workspace, Microsoft 365 and your tools\"]', 'Find Your Professional', '1796736435-12.jfif', 'Hands typing on a laptop', 'Virtual assistant · Admin · HR · Procurement');

-- --------------------------------------------------------

--
-- Table structure for table `steps`
--

CREATE TABLE `steps` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `num` varchar(5) NOT NULL,
  `when` varchar(50) NOT NULL,
  `title` varchar(100) NOT NULL,
  `text` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `steps`
--

INSERT INTO `steps` (`id`, `sort`, `num`, `when`, `title`, `text`) VALUES
(1, 0, '01', 'Day 0', 'Discovery call', '20 minutes on the role, skills, hours and tools.'),
(2, 0, '02', 'Day 1–2', 'Role brief', 'We agree the job spec and your fixed monthly price.'),
(3, 0, '03', 'Within 5 days', 'Shortlist of 3', 'Pre-screened on skills tests, English and communication.'),
(4, 0, '04', 'Week 1–2', 'Interview & choose', 'You run the interviews. Nothing is signed until you\'re sure.'),
(5, 0, '05', 'Week 3–4', 'Go live', 'They start in your systems. We handle payroll, laptop, office and HR.');

-- --------------------------------------------------------

--
-- Table structure for table `success_stories`
--

CREATE TABLE `success_stories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `role` varchar(150) NOT NULL,
  `company` varchar(150) DEFAULT NULL,
  `story` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `sort` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `success_stories`
--

INSERT INTO `success_stories` (`id`, `name`, `role`, `company`, `story`, `image`, `sort`, `is_active`) VALUES
(4, 'Shivansh Patel', 'Backend Engineer', 'SourceWise', 'Working as a Backend Engineer at SourceWise has been a highly rewarding experience. I’ve had the opportunity to work on challenging and meaningful projects that helped me strengthen my technical skills and grow professionally. The team is very collaborative and supportive, which creates a positive and motivating work environment.\n\nI truly appreciate the clear communication, approachable leadership, and culture of continuous learning within the company. I’ve always felt encouraged to share ideas and contribute beyond my core responsibilities.\n\nI would also like to acknowledge SourceWise for facilitating this opportunity. Their timely communication, regular feedback, and on-time salary processing have contributed greatly to a smooth and motivating experience overall.\n\nI look forward to continuing to learn, grow, and contribute to impactful projects in the future.', '1797064114-shivansh.webp', 4, 1),
(5, 'Anurag Chauhan', 'Backend Engineer', 'SourceWise', 'My journey with SourceWise Solutions has been truly positive. Through them, I got an opportunity to work with a leading UK-based company. It’s been more than a year now, and I’ve consistently received timely payments and strong professional support. What stands out most is their communication—regular feedback sessions and updates that keep us aligned with both employee and client expectations. SourceWise truly bridges the gap between professionals and global opportunities with reliability and care.', '1797064204-anurag.webp', 2, 1),
(6, 'Vijay', 'Quality Assurance', 'SourceWise', 'Joining SourceWise Tech Solutions Pvt. Ltd. has truly been one of the best decisions of my career. The work culture here is inspiring, flexible, and growth-focused. Our HR, Manish Gupta, is not just an HR professional but a genuinely approachable, supportive, and friendly person who always makes sure every team member feels valued.\n\nThe company’s structure and environment strongly encourage personal and professional development, making every day a rewarding learning experience. I’m really proud to be part of such a dynamic and people-oriented organization that values innovation, teamwork, and integrity.', 'story-vijay.webp', 7, 1),
(7, 'Manonmani Annamalai', 'Quality Assurance', 'SourceWise', 'Working as a QA engineer from home has been a great opportunity. The work environment is supportive, and I feel encouraged to share ideas and improve quality every day. I’m proud to contribute to delivering quality products and continuous improvement.', 'story-manonmani.webp', 10, 1),
(8, 'Amritha Ravikumar', 'Quality Assurance', 'SourceWise', 'Working with this team has been an incredible experience. The support from everyone makes it a great place to grow and learn every day.', 'story-amritha.webp', 8, 1),
(9, 'Ann Tressa Jon', 'Service Team', 'SourceWise', 'Hi, I\'m Ann. I\'ve been working with SourceWise for around a year, and I\'ve found the team to be super supportive and approachable. I appreciate the timely payments and the great work-life balance they offer, making for a really positive work environment.', 'story-ann.webp', 9, 1),
(10, 'Angela Raju', 'Service Team', 'SourceWise', 'SourceWise is more than just a workplace – it’s a community that inspires and supports you at every step. The environment here is collaborative and motivating, where every idea is valued and every effort is recognised. The culture here fuels both personal and professional  growth, making every challenge an opportunity and every achievement a shared celebration.', 'story-angela.webp', 3, 1),
(11, 'Kavya AnilJoseph', 'Service Team', 'SourceWise', 'SourceWise is a company that genuinely believes in its people. The culture here is supportive, reliable, and empowering, allowing employees like me to continuously learn, grow, and unlock new potential. Every day feels like a step toward something bigger.', 'story-kavya.webp', 1, 1),
(12, 'Ragini Mishra', 'Service Team', 'SourceWise', 'i am having such a great experience with SourceWise. From the start of my journey ,everything is handled with so much care and professionalism. The team is friendly, approachable, and always ready to help with a smile. What really stood out to me is the personal touch-they truly listen and make sure I am comfortable at every step. It feels less like dealing with a company and more like being taken care of by friends and family. I’m really grateful and would happily recommend them to anyone!❤️', 'story-ragini_mishra.webp', 5, 1),
(13, 'Swedha', 'Service Team', 'SourceWise', 'Thanks to SourceWise, I’ve had the chance to work with meaningful clients while enjoying the flexibility of remote work. It has empowered me to grow professionally without compromising my personal well-being—helping me achieve the balance I always aspired to', 'story-swedha.webp', 6, 1);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` int(10) UNSIGNED NOT NULL,
  `sort` smallint(6) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `quote` text NOT NULL,
  `name` varchar(100) NOT NULL,
  `title` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `sort`, `is_active`, `quote`, `name`, `title`) VALUES
(1, 0, 0, '[Client quote — how quickly the hire started, quality of work and communication. Awaiting approval.]', 'Sian Evans', 'HR · [Company]'),
(2, 0, 0, '[Client quote from a finance or operations client. Awaiting approval.]', '[Name]', '[Title] · NC Simple Books'),
(3, 2, 1, 'We partnered with SourceWise Solutions throughout 2025 and into early 2026 to support our technology resourcing requirements in the UK.\n\nWhat particularly impressed us was their ability to understand our business needs, technical requirements and organisational culture, enabling them to identify and introduce high-quality professionals who aligned with our expectations.\n\nThe team at SourceWise demonstrated an excellent combination of responsiveness, flexibility and commercial understanding. Their proactive communication, attention to detail and commitment to finding the right talent made the entire engagement seamless and efficient.\n\nWe particularly valued their partnership-led approach and their ability to adapt to our evolving resource requirements while maintaining a strong focus on quality.\n\nWe would confidently recommend SourceWise Solutions to organisations looking for a reliable, agile and trusted technology resourcing partner in the UK.', 'Olivier Reyner', 'Scene Matrix'),
(4, 1, 1, 'SourceWise Solutions has been an outstanding resourcing partner for EZNC Books. Their ability to understand our business needs, deliver high-quality talent and provide exceptional ongoing support has made them a valuable extension of our team. Their professionalism, transparency and commitment to our success make them a partner we would highly recommend.', 'Shubham Teotia', 'Founder, Easync');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@sourcewise.com', NULL, '$2y$12$QTxmDydtcLUadt1.WTtrn.tx0cuepHxwwiwQY/AmnCcuTgzlUz9xe', '1QG5pWpyqFzunsfWMSFM4OBS6jvHgJm0YCOh1ov63EBDHQN5al9KkqgNnD3g', '2026-12-08 06:51:03', '2026-12-08 06:51:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_slug_unique` (`slug`),
  ADD KEY `blogs_published_at_index` (`published_at`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `case_studies`
--
ALTER TABLE `case_studies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comparison_rows`
--
ALTER TABLE `comparison_rows`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `guarantees`
--
ALTER TABLE `guarantees`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leads`
--
ALTER TABLE `leads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `leads_email_index` (`email`),
  ADD KEY `leads_status_index` (`status`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `security_items`
--
ALTER TABLE `security_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `spotlights`
--
ALTER TABLE `spotlights`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `steps`
--
ALTER TABLE `steps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `success_stories`
--
ALTER TABLE `success_stories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `case_studies`
--
ALTER TABLE `case_studies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `comparison_rows`
--
ALTER TABLE `comparison_rows`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `guarantees`
--
ALTER TABLE `guarantees`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leads`
--
ALTER TABLE `leads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `security_items`
--
ALTER TABLE `security_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `spotlights`
--
ALTER TABLE `spotlights`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `steps`
--
ALTER TABLE `steps`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `success_stories`
--
ALTER TABLE `success_stories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
