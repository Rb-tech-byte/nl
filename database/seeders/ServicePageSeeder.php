<?php

namespace Database\Seeders;

use App\Models\ServicePage;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class ServicePageSeeder extends Seeder
{
    public function run(): void
    {
        $services = [
            [
                'title' => 'Research Consultation Services',
                'slug' => 'research-consultation',
                'short_description' => 'Empowering your academic and organizational research journey — from idea to publication.',
                'icon' => 'book',
                'order' => 1,
                'content' => $this->getResearchContent(),
            ],
            [
                'title' => 'Data Collection, Management & Analysis',
                'slug' => 'data-services',
                'short_description' => 'Turning raw data into actionable insights',
                'icon' => 'bar-chart',
                'order' => 2,
                'content' => $this->getDataContent(),
            ],
            [
                'title' => 'Recruitment & Employment Services',
                'slug' => 'recruitment-employment',
                'short_description' => 'Connecting Talent with Opportunity Across Tanzania',
                'icon' => 'people',
                'order' => 3,
                'content' => $this->getRecruitmentContent(),
            ],
            [
                'title' => 'Education Consultancy',
                'slug' => 'education-consultancy',
                'short_description' => 'Your trusted partner for academic guidance, admissions, scholarships, and more',
                'icon' => 'mortarboard',
                'order' => 4,
                'content' => $this->getEducationContent(),
            ],
            [
                'title' => 'ICT Services',
                'slug' => 'ict-services',
                'short_description' => 'Empowering individuals and organizations with smart, secure, and scalable ICT solutions',
                'icon' => 'laptop',
                'order' => 5,
                'content' => $this->getICTContent(),
            ],
            [
                'title' => 'Online Services & Registrations',
                'slug' => 'online-services',
                'short_description' => 'Fast, secure, and reliable support for your digital applications',
                'icon' => 'globe',
                'order' => 6,
                'content' => $this->getOnlineServicesContent(),
            ],
        ];

        foreach ($services as $service) {
            ServicePage::create($service);
        }
    }

    private function getResearchContent()
    {
        return <<<'HTML'
<h2>Research Consultation Services</h2>
<p class="lead">Empowering your academic and organizational research journey — from idea to publication.</p>

<p>At NL Consultants Tanzania, we offer end-to-end research consultancy services for students, professionals, researchers, institutions, and organizations. Whether you're preparing for academic success, publishing, or conducting business research, our experienced team is ready to support you through each phase of the research process.</p>

<hr class="my-5">

<h3>Our Core Research Services</h3>

<div class="service-block">
    <h4><i class="bi bi-file-earmark-text"></i> Dissertation & Thesis Support</h4>
    <p>We assist students at Bachelor's, Master's, Postgraduate, Diploma, and Professional Board levels in writing dissertations and theses. Whether you need help with a single chapter or full project support, we cover:</p>
    <ul>
        <li>Proposal Development</li>
        <li>Abstract Writing</li>
        <li>Introduction & Hypothesis</li>
        <li>Literature Review</li>
        <li>Methodology Design</li>
        <li>Data Collection & Analysis</li>
        <li>Results Interpretation</li>
        <li>Discussion & Conclusion</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-clipboard-data"></i> Proposal & Report Writing</h4>
    <p>We provide tailored consultation for research proposals and project reports for academic and institutional needs. Our team supports:</p>
    <ul>
        <li>Concept Note Development</li>
        <li>Study Background & Introduction</li>
        <li>Problem Statement & Research Objectives</li>
        <li>Literature Review</li>
        <li>Research Methodology & Tools</li>
        <li>Data Analysis and Interpretation</li>
        <li>Discussion of Findings</li>
        <li>Conclusion & Recommendations</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-graph-up"></i> Quantitative Research Services</h4>
    <p>We help you design and execute statistically sound quantitative research:</p>
    <ul>
        <li>Survey Design & Improvement</li>
        <li>Questionnaire Development</li>
        <li>Web-based Survey Tools</li>
        <li>Sampling Strategy</li>
        <li>Research Methodology</li>
        <li>Data Collection</li>
        <li>Statistical Reporting</li>
        <li>Visualization through Graphs & Charts</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-chat-quote"></i> Qualitative Research Services</h4>
    <p>We are skilled in extracting insights from non-numerical data:</p>
    <ul>
        <li>Focus Groups</li>
        <li>In-depth Interviews</li>
        <li>Observational Studies</li>
        <li>Secondary Data Analysis</li>
        <li>Open-ended Questionnaires</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-bar-chart-line"></i> Data Analysis & Visualization</h4>
    <p>We perform in-depth analysis using quantitative and qualitative tools:</p>
    <ul>
        <li>Quantitative (Descriptive & Inferential Stats)</li>
        <li>Qualitative Content/Thematic Analysis</li>
        <li>Presentation of Results with Charts/Graphs</li>
        <li>Statistical Software Support (SPSS, STATA, R, Excel, Python)</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-journal-text"></i> Articles, Papers & Manuscripts</h4>
    <p>Need to publish? We provide guidance or full support in writing:</p>
    <ul>
        <li>Academic Journal Articles</li>
        <li>Conference Papers</li>
        <li>Business Cases & Teaching Notes</li>
        <li>Professional Manuscripts</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-pencil-square"></i> Professional Editing Services</h4>
    <p>Enhance the clarity and professionalism of your research documents:</p>
    <ul>
        <li>Copy Editing (APA, MLA, Chicago, etc.)</li>
        <li>Manuscript Polishing</li>
        <li>Proofreading</li>
        <li>Formatting & Styling</li>
        <li>Plagiarism Removal & Citations Check</li>
    </ul>
</div>

<hr class="my-5">

<h3>Who We Serve:</h3>
<ul>
    <li>Bachelor, Master's, Postgraduate & Diploma Students</li>
    <li>Researchers, Lecturers & Academicians</li>
    <li>NGOs, Government Agencies & Private Institutions</li>
    <li>Corporate Clients & Research Firms</li>
</ul>

<hr class="my-5">

<h3>Why Choose NL Consultants for Research?</h3>
<div class="row">
    <div class="col-md-6">
        <p>✅ <strong>Expert Researchers</strong> – With a deep understanding of academic & market research</p>
        <p>✅ <strong>All-In-One Services</strong> – From title development to publication</p>
        <p>✅ <strong>Tech-Enabled Tools</strong> – Digital surveys, online collaboration, advanced statistical software</p>
    </div>
    <div class="col-md-6">
        <p>✅ <strong>Confidentiality & Ethics</strong> – We respect your data and academic integrity</p>
        <p>✅ <strong>Fast Turnaround</strong> – Time-sensitive support for dissertations, theses & proposals</p>
    </div>
</div>
HTML;
    }

    private function getDataContent()
    {
        return <<<'HTML'
<h2>Data Collection, Management & Analysis</h2>
<p class="lead">Turning raw data into actionable insights</p>

<p>At NL Consultants Tanzania, we provide end-to-end solutions for data collection, management, and analysis to support research, monitoring, and evidence-based decision-making. Our services are tailored to both qualitative and quantitative studies, utilizing the best tools, methodologies, and technologies for accurate, reliable, and ethical data handling.</p>

<hr class="my-5">

<h3>Our Strategic Approach</h3>
<p>Our comprehensive data collection strategy starts by understanding your objectives, identifying the target audience, and determining the type of data needed. Whether academic, organizational, or market-focused, we offer solutions across a wide range of sectors.</p>

<div class="service-block">
    <h4><i class="bi bi-chat-dots"></i> Qualitative Data Collection</h4>
    <p>We employ in-depth, context-rich methods for collecting and interpreting non-numerical data, ideal for capturing motivations, experiences, and behaviors.</p>
    
    <h5>Methods We Use:</h5>
    <ul>
        <li><strong>In-depth Interviews</strong> – One-on-one conversations for deep insight</li>
        <li><strong>Focus Groups</strong> – Small group discussions to explore perspectives</li>
        <li><strong>Observations</strong> – Real-time monitoring of behavior in context</li>
        <li><strong>Document Analysis</strong> – Examination of reports, records, and other relevant materials</li>
    </ul>
    
    <h5>Tools & Resources:</h5>
    <ul>
        <li>Interview Guides (semi-structured, open-ended)</li>
        <li>Audio/Video Recording Equipment</li>
        <li>Detailed Field Notes</li>
        <li>Ethical Participant Consent Forms</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-clipboard-data"></i> Quantitative Data Collection</h4>
    <p>Quantitative research focuses on structured data collection for statistical analysis. Our team designs efficient and scalable strategies tailored to your study size and complexity.</p>
    
    <h5>Methods We Use:</h5>
    <ul>
        <li><strong>Surveys</strong> – Online, telephone, or in-person questionnaires</li>
        <li><strong>Existing Data Analysis</strong> – Using available datasets for secondary insights</li>
    </ul>
    
    <h5>Tools & Resources:</h5>
    <ul>
        <li>Structured Questionnaires (closed-ended)</li>
        <li>Validated Scales & Instruments</li>
        <li>Digital or Paper-based Survey Forms</li>
        <li>Data Entry Templates</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-database"></i> Data Management Services</h4>
    <p>We offer reliable and secure systems for data processing, storage, and compliance:</p>
    <ul>
        <li><strong>Data Cleaning & Validation</strong> – Remove errors and inconsistencies</li>
        <li><strong>Data Integration</strong> – Merge datasets from multiple sources</li>
        <li><strong>Database Design & Maintenance</strong> – For structured long-term storage</li>
        <li><strong>Data Security & Compliance</strong> – Following national & international data protection standards</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-graph-up-arrow"></i> Data Analysis & Interpretation</h4>
    <p>We transform your raw data into insights with accurate, transparent analysis techniques.</p>
    
    <h5>Quantitative Analysis</h5>
    <ul>
        <li>Descriptive Statistics (Means, Percentages, Frequencies)</li>
        <li>Inferential Statistics (T-tests, ANOVA, Regression, etc.)</li>
        <li>Charts, Graphs & Tabulations</li>
        <li>Tools: SPSS, STATA, R, Excel, Python</li>
    </ul>
    
    <h5>Qualitative Analysis</h5>
    <ul>
        <li>Thematic & Content Analysis</li>
        <li>Coding with NVivo, Atlas.ti or manual techniques</li>
        <li>Summary Reports & Verbatim Transcripts</li>
    </ul>
</div>

<hr class="my-5">

<h3>Why Choose NL Consultants for Data Solutions?</h3>
<div class="row">
    <div class="col-md-6">
        <p>✅ <strong>Expert Team</strong> – Skilled statisticians, field researchers & analysts</p>
        <p>✅ <strong>Full Service</strong> – From survey design to reporting</p>
        <p>✅ <strong>Digital Capabilities</strong> – Web-based surveys, mobile data collection</p>
    </div>
    <div class="col-md-6">
        <p>✅ <strong>Confidential & Compliant</strong> – Adherence to ethical research practices</p>
        <p>✅ <strong>Custom Support</strong> – Tailored plans to match your objectives</p>
    </div>
</div>

<hr class="my-5">

<h3>Suitable For:</h3>
<ul>
    <li>Academic Research (Bachelor's, Master's, Postgraduate)</li>
    <li>NGOs & Development Projects</li>
    <li>Market & Consumer Research</li>
    <li>Government Agencies</li>
    <li>Corporate & Institutional Studies</li>
</ul>

<h3>Deliverables:</h3>
<ul>
    <li>Field Data Sets (Excel/SPSS)</li>
    <li>Cleaned & Validated Data</li>
    <li>Data Analysis Reports (PDF/Word)</li>
    <li>Visualizations (Charts, Tables, Dashboards)</li>
    <li>Summary Presentations (PPT)</li>
</ul>
HTML;
    }

    private function getRecruitmentContent()
    {
        return <<<'HTML'
<h2>Recruitment & Employment Services</h2>
<p class="lead">Connecting Talent with Opportunity Across Tanzania</p>

<p>At NL Consultants Tanzania, we provide professional recruitment and employment services that bridge the gap between employers and job seekers. Whether you're a company seeking top talent or a candidate looking for your next opportunity, we are your trusted partner in the job market.</p>

<hr class="my-5">

<h3>Who We Serve</h3>
<p>We work with:</p>
<ul>
    <li>Job Seekers (graduates, professionals, skilled/unskilled workers)</li>
    <li>Employers (corporate companies, NGOs, SMEs, startups)</li>
    <li>Institutions and Government Agencies</li>
</ul>

<hr class="my-5">

<h3>Our Key Employment Services</h3>

<div class="service-block">
    <h4>1. Job Placement Services</h4>
    <p>We assist job seekers in finding suitable, rewarding employment based on their skills, education, and career goals. Our job matching process is strategic, ensuring a good fit between candidates and employers.</p>
</div>

<div class="service-block">
    <h4>2. Recruitment Services for Employers</h4>
    <p>We help businesses source, screen, and hire qualified candidates. Whether for full-time, part-time, or contract roles, our process ensures timely, cost-effective, and reliable recruitment.</p>
</div>

<div class="service-block">
    <h4>3. CV Optimization & Interview Coaching</h4>
    <p>We prepare job seekers for success with:</p>
    <ul>
        <li>Professionally written CVs and cover letters</li>
        <li>Personalized interview training & confidence building</li>
        <li>Guidance on how to stand out in a competitive job market</li>
    </ul>
</div>

<div class="service-block">
    <h4>4. Labor Market Insights</h4>
    <p>We offer data-driven insights into:</p>
    <ul>
        <li>Hiring trends</li>
        <li>In-demand skills</li>
        <li>Industry growth sectors</li>
        <li>Salary benchmarks</li>
    </ul>
    <p>This information helps both job seekers and companies make informed decisions.</p>
</div>

<div class="service-block">
    <h4>5. Employee Outsourcing & HR Support</h4>
    <p>We provide managed staffing solutions for businesses:</p>
    <ul>
        <li>Payroll and contract management</li>
        <li>Compliance with Tanzanian labor laws</li>
        <li>Performance monitoring and staff training</li>
        <li>HR advisory services</li>
    </ul>
</div>

<hr class="my-5">

<h3>Why Choose NL Consultants for Recruitment?</h3>
<ul>
    <li><strong>Local Expertise</strong> – Deep understanding of the Tanzanian job market</li>
    <li><strong>Extensive Network</strong> – Across sectors like finance, IT, education, hospitality, logistics, and more</li>
    <li><strong>Efficient Screening</strong> – We shortlist candidates quickly without compromising on quality</li>
    <li><strong>Custom Solutions</strong> – Tailored recruitment for your business or project needs</li>
    <li><strong>End-to-End Support</strong> – From vacancy advertising to final onboarding</li>
</ul>

<hr class="my-5">

<h3>How to Get Started</h3>
<ul>
    <li><strong>Job Seekers:</strong> Submit your CV and view available positions on our job board.</li>
    <li><strong>Employers:</strong> Contact us to discuss your recruitment and staffing needs.</li>
</ul>

<p class="lead mt-4">Let's help you build your team — or become part of one!</p>

<div class="contact-info mt-4">
    <p><i class="bi bi-telephone"></i> <strong>Call:</strong> +255 757 662 630</p>
    <p><i class="bi bi-globe"></i> <strong>Visit:</strong> www.nlconsultants.co.tz</p>
    <p><i class="bi bi-envelope"></i> <strong>Email:</strong> info@nlconsultants.co.tz</p>
</div>
HTML;
    }

    private function getEducationContent()
    {
        return <<<'HTML'
<h2>Education Consultancy</h2>
<p class="lead">Your trusted partner for academic guidance, admissions, scholarships, and more</p>

<p>At NL Consultants Tanzania, we provide professional education consultancy services to help students, graduates, and working professionals achieve their academic and career goals — both locally and internationally.</p>

<p>From selecting the right institution to securing scholarships and verifying academic documents, we ensure every step is seamless and guided.</p>

<hr class="my-5">

<h3>Our Education Support Services</h3>

<div class="service-block">
    <h4><i class="bi bi-file-earmark-check"></i> Application & Admissions Support</h4>
    <p>We help individuals complete online applications and admissions to local and international educational institutions from colleges to universities.</p>
    <p>Whether you're starting a diploma, bachelor's, master's, or PhD, we will:</p>
    <ul>
        <li>Identify the best-fit institutions</li>
        <li>Support application form submission</li>
        <li>Guide document preparation</li>
        <li>Track application progress</li>
    </ul>
    <p class="text-primary"><strong>Don't miss your opportunity to study — let us apply for you!</strong></p>
</div>

<div class="service-block">
    <h4><i class="bi bi-award"></i> Scholarships & Funding Opportunities</h4>
    <p>Our team helps students identify and apply for local and international scholarships and education grants. Services include:</p>
    <ul>
        <li>Scholarship search based on eligibility</li>
        <li>Application writing & editing</li>
        <li>Guidance on funding requirements</li>
        <li>Follow-ups and communication support</li>
    </ul>
    <p class="text-primary"><strong>Education should never be limited by financial barriers — we help bridge the gap.</strong></p>
</div>

<div class="service-block">
    <h4><i class="bi bi-calendar-event"></i> Fellowships, Conferences & Academic Events</h4>
    <p>Want to participate in global opportunities such as fellowships, research forums, international conferences, or academic challenges?</p>
    <p>We help you:</p>
    <ul>
        <li>Find relevant opportunities (local & global)</li>
        <li>Prepare personal statements and letters</li>
        <li>Complete registrations and documentation</li>
        <li>Apply for sponsorships or entry support</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-building"></i> Educational Platforms & Services</h4>
    <p>We support your education-related activities and access to key academic systems in Tanzania.</p>
    <p>Our team can help with:</p>
    <ul>
        <li>NECTA, NACTE, TCU, and VETA services</li>
        <li>Exam result checking</li>
        <li>Certificate applications</li>
        <li>Appeals and document tracking</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-cash-stack"></i> Student Loan Application Assistance</h4>
    <p>We assist students in applying for study loans, such as:</p>
    <ul>
        <li>HESLB (Tanzania Higher Education Students' Loans Board)</li>
        <li>Local and international funding boards</li>
    </ul>
    <p>Our experts ensure:</p>
    <ul>
        <li>Proper documentation</li>
        <li>Accurate form filling</li>
        <li>Timely submission</li>
        <li>Follow-ups and appeals</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-patch-check"></i> Certificate Verification Services</h4>
    <p>We assist in verifying:</p>
    <ul>
        <li>Birth and Death Certificates (via RITA)</li>
        <li>Education Certificates (NECTA, NACTE, TCU)</li>
        <li>Other official documentation</li>
        <li>Ministry of Education confirmations</li>
    </ul>
    <p>Let us manage your verification processes smoothly and professionally.</p>
</div>

<hr class="my-5">

<h3>Who Can Benefit?</h3>
<ul>
    <li>Form Four and Form Six Leavers</li>
    <li>University Students & Graduates</li>
    <li>Working Professionals</li>
    <li>Tanzanian Students Studying Abroad</li>
    <li>Parents or Guardians Seeking Support for their Children</li>
</ul>

<hr class="my-5">

<h3>Why Choose NL Consultants?</h3>
<div class="row">
    <div class="col-md-6">
        <p>✅ <strong>Experienced Advisors</strong> – Knowledgeable about Tanzanian and global education systems</p>
        <p>✅ <strong>Personalized Support</strong> – Tailored to your education level and goals</p>
    </div>
    <div class="col-md-6">
        <p>✅ <strong>End-to-End Services</strong> – From choosing a school to getting your visa</p>
        <p>✅ <strong>Proven Track Record</strong> – Successful admissions, scholarships, and loan approvals</p>
    </div>
</div>
HTML;
    }

    private function getICTContent()
    {
        return <<<'HTML'
<h2>ICT Services</h2>
<p class="lead">Empowering individuals and organizations with smart, secure, and scalable ICT solutions</p>

<hr class="my-5">

<h3>Our ICT Services</h3>

<div class="service-block">
    <h4><i class="bi bi-laptop"></i> Computer Education & Digital Literacy</h4>
    <p>We provide practical computer training for beginners, students, professionals, and elders. Learn to:</p>
    <ul>
        <li>Understand hardware & software</li>
        <li>Use essential tools like MS Office, Google Workspace</li>
        <li>Navigate the Internet safely</li>
        <li>Handle digital documents & communication platforms</li>
    </ul>
    <p class="text-primary"><strong>No background in ICT? No problem. We make it easy.</strong></p>
</div>

<div class="service-block">
    <h4><i class="bi bi-globe"></i> Website Design & Development</h4>
    <p>We create professional websites for:</p>
    <ul>
        <li>Businesses</li>
        <li>Schools & NGOs</li>
        <li>Government institutions</li>
        <li>Blogs & Personal Portfolios</li>
    </ul>
    <p>We also offer:</p>
    <ul>
        <li>Landing Pages & Business Websites</li>
        <li>Custom Blog Design</li>
        <li>Domain Registration & Hosting</li>
        <li>Business Emails Setup</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-windows"></i> Windows & Software Installation</h4>
    <p>Having system issues or need new software? We offer:</p>
    <ul>
        <li>Windows OS Installation & Activation</li>
        <li>Software Setup (MS Office, design tools, etc.)</li>
        <li>Security & Antivirus Installation</li>
        <li>System Configuration & Troubleshooting</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-megaphone"></i> Advertising Services</h4>
    <p>Want to promote your brand, event, or product? We:</p>
    <ul>
        <li>Create engaging visual and text-based ads</li>
        <li>Host ads on our websites, social media, and blog networks</li>
        <li>Assist with content creation, audience targeting & reporting</li>
    </ul>
    <p>Boost your visibility with smart, localized ad solutions.</p>
</div>

<div class="service-block">
    <h4><i class="bi bi-gear"></i> General ICT Services</h4>
    <p>We also offer:</p>
    <ul>
        <li>Website & Blog Maintenance</li>
        <li>Domain Names (registration & renewal)</li>
        <li>Web Hosting Services</li>
        <li>Professional Business Emails</li>
        <li>System Backup & Recovery</li>
    </ul>
</div>

<hr class="my-5">

<h3>Who Benefits from Our ICT Services?</h3>
<ul>
    <li>Students & job seekers needing computer literacy</li>
    <li>Entrepreneurs building their digital brand</li>
    <li>Institutions in need of websites and systems</li>
    <li>Anyone facing technical challenges with their computers</li>
</ul>

<hr class="my-5">

<h3>Why Choose NL Consultants for ICT?</h3>
<div class="row">
    <div class="col-md-6">
        <p>✅ <strong>Experienced Developers & Technicians</strong></p>
        <p>✅ <strong>Affordable Pricing with Ongoing Support</strong></p>
    </div>
    <div class="col-md-6">
        <p>✅ <strong>All-in-One Services:</strong> Design, Hosting, Maintenance</p>
        <p>✅ <strong>Training & Capacity Building Available</strong></p>
    </div>
</div>
HTML;
    }

    private function getOnlineServicesContent()
    {
        return <<<'HTML'
<h2>Online Services & Registrations</h2>
<p class="lead">Fast, secure, and reliable support for your digital applications</p>

<p>At NL Consultants Tanzania, we make online applications simple. Whether you're registering a business, applying for a student loan, or filling out education or government forms, we help you complete the process quickly, correctly, and confidently.</p>

<p>We assist individuals, students, job seekers, and businesses to navigate complex digital platforms and government portals.</p>

<hr class="my-5">

<h3>Need Help with an Online Application?</h3>
<p class="lead">We're here to listen to your concern and act fast.</p>
<p>Just call or message us with the service you need — and we'll do the rest.</p>

<hr class="my-5">

<h3>Our Online Application Services Include:</h3>

<div class="service-block">
    <h4><i class="bi bi-building"></i> Company & Business Registration</h4>
    <p>We assist in:</p>
    <ul>
        <li>Business Name Registration</li>
        <li>Company Incorporation (BRELA)</li>
        <li>TIN Numbers (TRA)</li>
        <li>NIDA Registration (National ID)</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-mortarboard"></i> Education & Scholarships Applications</h4>
    <p>From high school to higher education — we support:</p>
    <ul>
        <li>University Admissions (TCU, NACTE, NECTA, VETA)</li>
        <li>Scholarship & Grant Applications</li>
        <li>Loan Applications (e.g. HESLB)</li>
        <li>Certificate Verification (RITA, NECTA, NACTE)</li>
        <li>Exam Result Appeals & Checking</li>
        <li>VETA and TVET Course Enrollments</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-passport"></i> Visa & Travel Documentation</h4>
    <p>Need help with immigration forms? We guide and submit applications for:</p>
    <ul>
        <li>Study Visas</li>
        <li>Work & Residence Permits</li>
        <li>International Travel Visas</li>
        <li>Supporting Documents Compilation</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-briefcase"></i> Jobs, Careers & Internships</h4>
    <p>Let us help you complete:</p>
    <ul>
        <li>Government Job Portals (AJIRA, TAESA)</li>
        <li>Internship Applications</li>
        <li>CV Submissions to employers</li>
        <li>Online Job Board Registrations</li>
    </ul>
</div>

<div class="service-block">
    <h4><i class="bi bi-book"></i> School & University Portals</h4>
    <p>We assist students and parents in applying to:</p>
    <ul>
        <li>Local & International Schools</li>
        <li>Colleges & Vocational Institutions</li>
        <li>Distance Learning Programs</li>
        <li>eLearning Platforms and Credential Access</li>
    </ul>
</div>

<hr class="my-5">

<h3>Why Choose NL Consultants?</h3>
<div class="row">
    <div class="col-md-6">
        <p>✅ <strong>Fast Response</strong> – Immediate support when you're stuck</p>
        <p>✅ <strong>Experienced with Tanzanian & Global Platforms</strong></p>
    </div>
    <div class="col-md-6">
        <p>✅ <strong>Confidentiality Guaranteed</strong> – Your documents are secure</p>
        <p>✅ <strong>End-to-End Support</strong> – From login to submission</p>
    </div>
</div>
HTML;
    }
}
