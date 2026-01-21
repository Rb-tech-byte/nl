<?php

namespace Database\Seeders;

use App\Models\Objective;
use Illuminate\Database\Seeder;

class ObjectiveSeeder extends Seeder
{
    public function run(): void
    {
        $objectives = [
            [
                'title' => 'Academic Excellence',
                'slug' => 'academic-excellence',
                'description' => 'Helping students achieve their best scores',
                'icon' => 'award',
                'order' => 1,
                'content' => '<p>We are committed to helping students achieve academic excellence through comprehensive research support, expert guidance, and quality assurance in all academic endeavors.</p><p>Our team of experienced researchers and academic consultants work closely with students to ensure they produce high-quality work that meets international academic standards.</p>',
            ],
            [
                'title' => 'Accessible Research',
                'slug' => 'accessible-research',
                'description' => 'Making research resources available to all',
                'icon' => 'globe',
                'order' => 2,
                'content' => '<p>We believe that quality research support should be accessible to everyone. Our services are designed to be affordable and available to students from all backgrounds.</p><p>We provide comprehensive research resources, tools, and guidance to ensure that every student has the opportunity to excel in their academic pursuits.</p>',
            ],
            [
                'title' => 'Innovation & Learning',
                'slug' => 'innovation-learning',
                'description' => 'Fostering a culture of continuous improvements',
                'icon' => 'lightbulb',
                'order' => 3,
                'content' => '<p>We embrace innovation and continuous learning in all our services. Our team stays updated with the latest research methodologies, tools, and best practices.</p><p>We encourage creative thinking and innovative approaches to research and problem-solving, ensuring our clients receive cutting-edge support.</p>',
            ],
            [
                'title' => 'Student Support',
                'slug' => 'student-support',
                'description' => 'Guiding you every step of the way',
                'icon' => 'people',
                'order' => 4,
                'content' => '<p>Our commitment to student support goes beyond just providing services. We offer personalized guidance, mentorship, and continuous support throughout your academic journey.</p><p>From initial consultation to final submission, we are with you every step of the way, ensuring you have the support you need to succeed.</p>',
            ],
        ];

        foreach ($objectives as $objective) {
            Objective::create($objective);
        }
    }
}
