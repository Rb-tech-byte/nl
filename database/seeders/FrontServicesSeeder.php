<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\FrontService;

class FrontServicesSeeder extends Seeder
{
    public function run()
    {
        $services = [
            // Research Consultation Services
            [
                'title' => 'Core Research Services',
                'slug' => 'core-research-services',
                'category' => 'Research Consultation',
                'short_description' => 'End-to-end research consultancy services for students, professionals, and institutions.',
                'description' => 'We assist students at Bachelor’s, Master’s, Postgraduate, Diploma, and Professional Board levels in writing dissertations and theses.',
                'icon' => 'fa fa-book-reader',
                'features' => json_encode([
                    'Proposal Development',
                    'Abstract Writing',
                    'Introduction & Hypothesis',
                    'Literature Review',
                    'Methodology Design',
                    'Data Collection & Analysis',
                    'Results Interpretation',
                    'Discussion & Conclusion'
                ])
            ],
            [
                'title' => 'Proposal & Report Writing',
                'slug' => 'proposal-report-writing',
                'category' => 'Research Consultation',
                'short_description' => 'Tailored consultation for research proposals and project reports.',
                'description' => 'We provide tailored consultation for research proposals and project reports for academic and institutional needs.',
                'icon' => 'fa fa-file-alt',
                'features' => json_encode([
                    'Concept Note Development',
                    'Study Background & Introduction',
                    'Problem Statement & Objectives',
                    'Literature Review',
                    'Research Methodology',
                    'Data Analysis',
                    'Discussion of Findings',
                    'Conclusion & Recommendations'
                ])
            ],
            [
                'title' => 'Quantitative Research Services',
                'slug' => 'quantitative-research',
                'category' => 'Research Consultation',
                'short_description' => 'Design and execute statistically sound quantitative research.',
                'description' => 'We help you design and execute statistically sound quantitative research using modern tools and methodologies.',
                'icon' => 'fa fa-chart-line',
                'features' => json_encode([
                    'Survey Design & Improvement',
                    'Questionnaire Development',
                    'Web-based Survey Tools',
                    'Sampling Strategy',
                    'Research Methodology',
                    'Data Collection',
                    'Statistical Reporting',
                    'Visualization (Graphs & Charts)'
                ])
            ],
            [
                'title' => 'Qualitative Research Services',
                'slug' => 'qualitative-research',
                'category' => 'Research Consultation',
                'short_description' => 'Extracting insights from non-numerical data.',
                'description' => 'We are skilled in extracting insights from non-numerical data using various qualitative methods.',
                'icon' => 'fa fa-comments',
                'features' => json_encode([
                    'Focus Groups',
                    'In-depth Interviews',
                    'Observational Studies',
                    'Secondary Data Analysis',
                    'Open-ended Questionnaires'
                ])
            ],
            [
                'title' => 'Data Analysis & Visualization',
                'slug' => 'data-analysis-visualization',
                'category' => 'Research Consultation',
                'short_description' => 'In-depth analysis using quantitative and qualitative tools.',
                'description' => 'We perform in-depth analysis and visualization to transform data into actionable insights.',
                'icon' => 'fa fa-chart-pie',
                'features' => json_encode([
                    'Quantitative (Descriptive & Inferential Stats)',
                    'Qualitative Content/Thematic Analysis',
                    'Charts/Graphs Presentation',
                    'Statistical Software Support (SPSS, STATA, R, Excel, Python)'
                ])
            ],
            [
                'title' => 'Articles, Papers & Manuscripts',
                'slug' => 'articles-papers-manuscripts',
                'category' => 'Research Consultation',
                'short_description' => 'Full support in writing academic journal articles and conference papers.',
                'description' => 'Need to publish? We provide guidance or full support in writing academic and professional manuscripts.',
                'icon' => 'fa fa-newspaper',
                'features' => json_encode([
                    'Academic Journal Articles',
                    'Conference Papers',
                    'Business Cases & Teaching Notes',
                    'Professional Manuscripts'
                ])
            ],
            [
                'title' => 'Professional Editing Services',
                'slug' => 'professional-editing',
                'category' => 'Research Consultation',
                'short_description' => 'Enhance the clarity and professional look of your research documents.',
                'description' => 'We offer professional editing services to polish your manuscripts and ensure they meet academic standards.',
                'icon' => 'fa fa-pen-fancy',
                'features' => json_encode([
                    'Copy Editing (APA, MLA, Chicago)',
                    'Manuscript Polishing',
                    'Proofreading',
                    'Formatting & Styling',
                    'Plagiarism Removal & Citations Check'
                ])
            ],

            // Data Collection Services
            [
                'title' => 'Qualitative Data Collection',
                'slug' => 'qualitative-data-collection',
                'category' => 'Data Collection',
                'short_description' => 'In-depth, context-rich methods for collecting non-numerical data.',
                'description' => 'We employ in-depth, context-rich methods for collecting and interpreting non-numerical data.',
                'icon' => 'fa fa-user-friends',
                'features' => json_encode([
                    'In-depth Interviews',
                    'Focus Groups',
                    'Observations',
                    'Document Analysis',
                    'Audio/Video Recording'
                ])
            ],
            [
                'title' => 'Quantitative Data Collection',
                'slug' => 'quantitative-data-collection',
                'category' => 'Data Collection',
                'short_description' => 'Structured data collection for statistical analysis.',
                'description' => 'Our team designs efficient and scalable strategies for structured data collection.',
                'icon' => 'fa fa-clipboard-list',
                'features' => json_encode([
                    'Surveys (Online, Telephone, In-person)',
                    'Structured Questionnaires',
                    'Validated Scales',
                    'Digital/Paper Survey Forms',
                    'Data Entry'
                ])
            ],
            [
                'title' => 'Data Management Services',
                'slug' => 'data-management',
                'category' => 'Data Collection',
                'short_description' => 'Reliable and secure systems for data processing and storage.',
                'description' => 'We offer reliable and secure systems for data processing, storage, and compliance.',
                'icon' => 'fa fa-database',
                'features' => json_encode([
                    'Data Cleaning & Validation',
                    'Data Integration',
                    'Database Design & Maintenance',
                    'Data Security & Compliance'
                ])
            ],

            // Recruitment
            [
                'title' => 'Job Placement Services',
                'slug' => 'job-placement',
                'category' => 'Recruitment',
                'short_description' => 'Matching job seekers with suitable employment.',
                'description' => 'We assist job seekers in finding suitable, rewarding employment based on their skills and goals.',
                'icon' => 'fa fa-briefcase',
                'features' => json_encode([
                    'Strategic Job Matching',
                    'Career Goal Alignment',
                    'Skill Assessment'
                ])
            ],
            [
                'title' => 'Recruitment for Employers',
                'slug' => 'employer-recruitment',
                'category' => 'Recruitment',
                'short_description' => 'Source, screen, and hire qualified candidates.',
                'description' => 'We help businesses source, screen, and hire qualified candidates for various roles.',
                'icon' => 'fa fa-user-tie',
                'features' => json_encode([
                    'Candidate Sourcing',
                    'Screening & Interviewing',
                    'Cost-effective Recruitment',
                    'Timely Hiring'
                ])
            ],
            [
                'title' => 'CV Optimization & Coaching',
                'slug' => 'cv-optimization',
                'category' => 'Recruitment',
                'short_description' => 'Prepare for success with professional CVs and interview skills.',
                'description' => 'We prepare job seekers for success with optimized CVs and personalized coaching.',
                'icon' => 'fa fa-file-signature',
                'features' => json_encode([
                    'Professional CV Writing',
                    'Cover Letters',
                    'Interview Coaching',
                    'Confidence Building'
                ])
            ],
            
            // Education
            [
                'title' => 'Application & Admissions',
                'slug' => 'application-admissions',
                'category' => 'Education',
                'short_description' => 'Support for local and international university applications.',
                'description' => 'We help individuals complete online applications and admissions to local and international institutions.',
                'icon' => 'fa fa-university',
                'features' => json_encode([
                    'Institution Identification',
                    'Application Submission',
                    'Document Preparation',
                    'Progress Tracking'
                ])
            ],
            [
                'title' => 'Scholarships & Funding',
                'slug' => 'scholarships-funding',
                'category' => 'Education',
                'short_description' => 'Identify and apply for scholarships and grants.',
                'description' => 'Our team helps students identify and apply for local and international scholarships.',
                'icon' => 'fa fa-graduation-cap',
                'features' => json_encode([
                    'Scholarship Search',
                    'Application Writing',
                    'Funding Guidance',
                    'Follow-ups'
                ])
            ],

            // ICT
            [
                'title' => 'Computer Education',
                'slug' => 'computer-education',
                'category' => 'ICT Services',
                'short_description' => 'Practical computer training for all levels.',
                'description' => 'We provide practical computer training for beginners, students, professionals, and elders.',
                'icon' => 'fa fa-laptop-code',
                'features' => json_encode([
                    'Hardware & Software Basics',
                    'MS Office & Google Workspace',
                    'Internet Safety',
                    'Digital Communication'
                ])
            ],
            [
                'title' => 'Website Design & Dev',
                'slug' => 'website-design',
                'category' => 'ICT Services',
                'short_description' => 'Professional websites for businesses and institutions.',
                'description' => 'We create professional websites for businesses, schools, NGOs, and individuals.',
                'icon' => 'fa fa-code',
                'features' => json_encode([
                    'Business Websites',
                    'Landing Pages',
                    'Custom Blog Design',
                    'Domain & Hosting'
                ])
            ],

            // Online Services
            [
                'title' => 'Company Registration',
                'slug' => 'company-registration',
                'category' => 'Online Services',
                'short_description' => 'Assistance with BRELA, TRA, and NIDA registrations.',
                'description' => 'We assist with business name registration, incorporation, TIN numbers, and NIDA registration.',
                'icon' => 'fa fa-building',
                'features' => json_encode([
                    'Business Name Registration',
                    'Company Incorporation (BRELA)',
                    'TIN Numbers (TRA)',
                    'NIDA Registration'
                ])
            ],
             [
                'title' => 'Visa & Travel Docs',
                'slug' => 'visa-travel',
                'category' => 'Online Services',
                'short_description' => 'Guidance for study visas and work permits.',
                'description' => 'We guide and submit applications for study visas, work permits, and travel documentation.',
                'icon' => 'fa fa-plane',
                 'features' => json_encode([
                    'Study Visas',
                    'Work & Residence Permits',
                    'International Travel Visas',
                    'Document Compilation'
                ])
            ]
        ];

        foreach ($services as $service) {
            FrontService::updateOrCreate(
                ['slug' => $service['slug']],
                $service
            );
        }
    }
}
