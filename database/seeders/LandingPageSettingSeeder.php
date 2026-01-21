<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\LandingPageSetting;

class LandingPageSettingSeeder extends Seeder
{
    public function run()
    {
        $features = [
            ['icon' => 'fa fa-pen-nib', 'title' => 'Expert Writing', 'text' => 'Top-tier academic writers with PhDs and Masters.'],
            ['icon' => 'fa fa-bolt', 'title' => 'Fast Delivery', 'text' => 'Meet your deadlines with our prompt delivery.'],
            ['icon' => 'fa fa-shield-alt', 'title' => 'Quality Assured', 'text' => 'Plagiarism-free and high-quality content guaranteed.'],
            ['icon' => 'fa fa-headset', 'title' => '24/7 Support', 'text' => 'Always available to assist you with your queries.'],
        ];

        $services = [
            ['icon' => 'fa fa-search', 'title' => 'Research Titles', 'text' => 'Fresh, impactful titles for your research study.', 'link' => '#'],
            ['icon' => 'fa fa-file-alt', 'title' => 'Research Proposal', 'text' => 'Clear and convincing proposals to get approved.', 'link' => '#'],
            ['icon' => 'fa fa-book', 'title' => 'Thesis & Dissertation', 'text' => 'Comprehensive writing support for your final paper.', 'link' => '#'],
        ];
        
        $about = [
            'heading' => 'About Us',
            'subheading' => 'Empowering Your Research Journey',
            'content' => 'At NL Consultants, we are dedicated to empowering students and researchers with high-quality research guidance. We simplify the research journey providing practical solutions.',
            'list' => ['Expert Consultants', 'Timely Delivery', 'Quality Assurance', 'Professional Support'],
            'image' => 'about-img-circle' 
        ];

        $objectives = [
             ['icon' => 'fa fa-award', 'title' => 'Academic Excellence', 'text' => 'Helping students achieve their best scores.'],
             ['icon' => 'fa fa-globe', 'title' => 'Accessible Research', 'text' => 'Making research resources available to all.'],
             ['icon' => 'fa fa-lightbulb', 'title' => 'Innovation & Learning', 'text' => 'Fostering a culture of continuous improvements.'],
             ['icon' => 'fa fa-hand-holding-heart', 'title' => 'Student Support', 'text' => 'Guiding you every step of the way.'],
        ];

        $stats = [
             ['number' => '1000+', 'label' => 'Research Papers'],
             ['number' => '500+', 'label' => 'Happy Students'],
             ['number' => '50+', 'label' => 'Expert Writers'],
             ['number' => '99%', 'label' => 'Success Rate'],
        ];

        $cta = [
            'title' => 'Ready to Excel in Your Research?',
            'text' => 'Join 1000+ students who trust NL Consultants for their academic success.',
            'button_text' => 'Get Started Now',
            'button_link' => 'register',
            'secondary_button_text' => 'Chat with Us',
            'secondary_button_link' => '#'
        ];
        
        $menu = [
            ['label' => 'Services', 'link' => '#'],
            ['label' => 'About', 'link' => '#'],
            ['label' => 'Pricing', 'link' => '#'],
            ['label' => 'Contact', 'link' => '#']
        ];

        // Check if existing
        if (LandingPageSetting::count() == 0) {
             LandingPageSetting::create([
                'hero_heading' => 'Your Academic Research, Simplified',
                'hero_text' => 'Professional content writing services, expert guidance, and comprehensive research support for students.',
                'hero_button_text' => 'Get Started',
                'hero_button_link' => 'register',
                'hero_button_2_text' => 'Sign In',
                'hero_button_2_link' => 'login',
                'hero_background_image' => null,
                'features' => $features,
                'services' => $services,
                'about' => $about,
                'objectives' => $objectives,
                'stats' => $stats,
                'cta' => $cta,
                'navbar_menu' => $menu,
            ]);
        }
    }
}
