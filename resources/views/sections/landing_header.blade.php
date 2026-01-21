<style>
    :root {
        --primary-color: #667eea;
        --secondary-color: #764ba2;
        --accent-color: #ffd700;
        --text-dark: #2d3748;
        --text-light: #ffffff;
        --bg-light: #f7fafc;
        --link-hover: #667eea;
    }
    
    /* ========== MODERN NAVBAR ========== */
    .landing-navbar {
        background-color: rgba(255, 255, 255, 0.98);
        backdrop-filter: blur(10px);
        padding: 16px 0;
        box-shadow: 0 2px 20px rgba(0,0,0,0.08);
        position: sticky;
        top: 0;
        z-index: 1000;
        border-bottom: 3px solid var(--primary-color);
        transition: all 0.3s ease;
    }

    .landing-navbar.scrolled {
        padding: 12px 0;
        box-shadow: 0 4px 30px rgba(0,0,0,0.12);
    }

    .navbar-container {
        display: flex;
        justify-content: space-between;
        align-items: center;
        max-width: 1200px;
        margin: 0 auto;
        padding: 0 20px;
    }

    /* Logo */
    .landing-navbar .logo {
        font-weight: 800;
        font-size: 28px;
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        display: flex;
        align-items: center;
        text-decoration: none;
        transition: all 0.3s ease;
    }

    .landing-navbar .logo:hover {
        transform: scale(1.05);
    }

    .landing-navbar .logo img {
        height: 45px;
        margin-right: 12px;
        transition: transform 0.3s ease;
    }

    .landing-navbar .logo:hover img {
        transform: rotate(360deg);
    }

    /* Desktop Navigation */
    .nav-links {
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .nav-links a {
        color: var(--text-dark);
        padding: 10px 18px;
        font-weight: 600;
        font-size: 15px;
        text-decoration: none;
        border-radius: 8px;
        transition: all 0.3s ease;
        position: relative;
    }

    .nav-links a::after {
        content: '';
        position: absolute;
        bottom: 5px;
        left: 50%;
        transform: translateX(-50%) scaleX(0);
        width: 80%;
        height: 2px;
        background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
        transition: transform 0.3s ease;
    }

    .nav-links a:hover {
        color: var(--primary-color);
        background: rgba(102, 126, 234, 0.1);
    }

    .nav-links a:hover::after {
        transform: translateX(-50%) scaleX(1);
    }

    /* ========== MEGA MENU ========== */
    .mega-menu-wrapper {
        position: relative;
    }

    .mega-menu-trigger {
        display: flex;
        align-items: center;
        gap: 4px;
    }

    .mega-menu-trigger i {
        font-size: 10px;
        transition: transform 0.3s ease;
    }

    .mega-menu-wrapper:hover .mega-menu-trigger i {
        transform: rotate(180deg);
    }

    .mega-menu-dropdown {
        position: absolute;
        top: 100%;
        left: 50%;
        transform: translateX(-50%);
        background: white;
        border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.15);
        padding: 30px;
        min-width: 800px;
        opacity: 0;
        visibility: hidden;
        transition: all 0.3s ease;
        margin-top: 20px;
        z-index: 1000;
    }

    .mega-menu-wrapper:hover .mega-menu-dropdown,
    .mega-menu-wrapper.open .mega-menu-dropdown {
        opacity: 1;
        visibility: visible;
        margin-top: 10px;
    }

    .mega-menu-content {
        display: grid;
        grid-template-columns: repeat(3, 1fr);
        gap: 30px;
    }

    .mega-menu-column {
        display: flex;
        flex-direction: column;
        gap: 8px;
    }

    .mega-menu-title {
        font-weight: 700;
        color: var(--text-dark);
        margin-bottom: 12px;
        padding-bottom: 12px;
        border-bottom: 2px solid #e2e8f0;
        display: flex;
        align-items: center;
        gap: 8px;
        font-size: 14px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .mega-menu-title i {
        color: var(--primary-color);
        font-size: 16px;
    }

    .mega-menu-item {
        display: flex;
        align-items: flex-start;
        gap: 12px;
        padding: 12px;
        border-radius: 8px;
        text-decoration: none;
        color: var(--text-dark);
        transition: all 0.3s ease;
    }

    .mega-menu-item:hover {
        background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
        transform: translateX(5px);
        text-decoration: none;
    }

    .mega-menu-item i {
        font-size: 20px;
        color: var(--primary-color);
        min-width: 20px;
        margin-top: 2px;
    }

    .mega-menu-item div {
        display: flex;
        flex-direction: column;
        gap: 4px;
    }

    .mega-menu-item strong {
        font-weight: 600;
        font-size: 14px;
        color: var(--text-dark);
    }

    .mega-menu-item small {
        font-size: 12px;
        color: #718096;
        line-height: 1.4;
    }

    .mega-menu-view-all {
        margin-top: 8px;
        padding: 10px 12px;
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        text-align: center;
        border-radius: 8px;
        font-weight: 600;
        font-size: 13px;
        text-decoration: none;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }

    .mega-menu-view-all:hover {
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    /* Mobile Menu Toggle */
    .mobile-menu-toggle {
        display: none;
        flex-direction: column;
        gap: 5px;
        cursor: pointer;
        padding: 8px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }

    .mobile-menu-toggle:hover {
        background: rgba(102, 126, 234, 0.1);
    }

    .mobile-menu-toggle span {
        width: 28px;
        height: 3px;
        background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
        border-radius: 2px;
        transition: all 0.3s ease;
    }

    .mobile-menu-toggle.active span:nth-child(1) {
        transform: rotate(45deg) translate(8px, 8px);
    }

    .mobile-menu-toggle.active span:nth-child(2) {
        opacity: 0;
    }

    .mobile-menu-toggle.active span:nth-child(3) {
        transform: rotate(-45deg) translate(7px, -7px);
    }

    /* Mobile Navigation */
    .mobile-nav {
        display: none;
        position: fixed;
        top: 80px;
        left: 0;
        right: 0;
        background: white;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        max-height: 0;
        overflow: hidden;
        transition: max-height 0.4s ease;
    }

    .mobile-nav.active {
        max-height: calc(100vh - 80px);
        overflow-y: auto;
    }

    .mobile-nav a {
        display: block;
        padding: 16px 24px;
        color: var(--text-dark);
        text-decoration: none;
        font-weight: 600;
        border-bottom: 1px solid #e2e8f0;
        transition: all 0.3s ease;
    }

    .mobile-nav a:hover {
        background: linear-gradient(90deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
        padding-left: 32px;
        color: var(--primary-color);
    }

    .mobile-menu-section {
        border-top: 1px solid #e2e8f0;
    }

    .mobile-section-title {
        padding: 12px 24px;
        font-weight: 700;
        font-size: 13px;
        color: var(--primary-color);
        text-transform: uppercase;
        letter-spacing: 0.5px;
        background: rgba(102, 126, 234, 0.05);
    }

    .mobile-submenu-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px 24px 12px 40px !important;
        color: var(--text-dark);
        text-decoration: none;
        font-weight: 500;
        font-size: 14px;
        border-bottom: 1px solid #f1f3f5;
        transition: all 0.3s ease;
    }

    .mobile-submenu-item i {
        color: var(--primary-color);
        font-size: 16px;
    }

    .mobile-submenu-item:hover {
        background: linear-gradient(90deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
        padding-left: 48px !important;
        color: var(--primary-color);
    }

    /* Auth Buttons */
    .auth-buttons {
        display: flex;
        align-items: center;
        gap: 12px;
    }

    .auth-buttons .user-name {
        font-weight: 700;
        color: var(--text-dark);
        margin-right: 8px;
    }

    .btn-custom {
        border-radius: 50px;
        padding: 10px 24px;
        font-weight: 600;
        font-size: 14px;
        transition: all 0.3s ease;
        text-decoration: none;
        display: inline-block;
        border: 2px solid transparent;
    }

    .btn-primary-custom {
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        color: white;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
    }

    .btn-primary-custom:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .btn-outline-custom {
        border: 2px solid var(--primary-color);
        color: var(--primary-color);
        background: transparent;
    }

    .btn-outline-custom:hover {
        background: linear-gradient(135deg, var(--primary-color) 0%, var(--secondary-color) 100%);
        color: white;
        text-decoration: none;
    }

    /* ========== RESPONSIVE DESIGN (Mobile First) ========== */
    @media (max-width: 992px) {
        .nav-links {
            display: none;
        }

        .mega-menu-wrapper {
            display: none;
        }

        .mobile-menu-toggle {
            display: flex;
        }

        .mobile-nav {
            display: block;
        }

        .auth-buttons .user-name {
            display: none;
        }

        .btn-custom {
            padding: 8px 16px;
            font-size: 13px;
        }
    }

    @media (max-width: 576px) {
        .landing-navbar .logo {
            font-size: 22px;
        }

        .landing-navbar .logo img {
            height: 35px;
        }

        .auth-buttons {
            gap: 8px;
        }

        .btn-custom {
            padding: 8px 14px;
            font-size: 12px;
        }
    }
</style>

<nav class="landing-navbar" id="mainNavbar">
    <div class="navbar-container">
        <!-- Logo -->
        <a href="/" class="logo">
            <img src="{{ global_setting()->logo_url }}" alt="Logo">
            <span class="d-none d-sm-inline">{{ global_setting()->app_name }}</span>
        </a>

        <!-- Desktop Navigation -->
        <div class="nav-links">
            <a href="/">Home</a>
            
            <!-- Mega Menu Dropdown -->
            <div class="mega-menu-wrapper">
                <a href="#" class="mega-menu-trigger">
                    Explore <i class="fas fa-chevron-down ml-1"></i>
                </a>
                <div class="mega-menu-dropdown">
                    <div class="mega-menu-content">
                        <!-- Services Column -->
                        <div class="mega-menu-column">
                            <h6 class="mega-menu-title">
                                <i class="bi bi-briefcase"></i> Our Services
                            </h6>
                            @php
                                $services = \App\Models\ServicePage::active()->orderBy('order')->limit(6)->get();
                            @endphp
                            @if($services->count() > 0)
                                @foreach($services as $service)
                                    <a href="{{ route('front.service', $service->slug) }}" class="mega-menu-item">
                                        <i class="bi bi-{{ $service->icon ?? 'arrow-right' }}"></i>
                                        <div>
                                            <strong>{{ $service->title }}</strong>
                                        </div>
                                    </a>
                                @endforeach
                                <a href="{{ route('public.services') }}" class="mega-menu-view-all">
                                    View All Services <i class="fas fa-arrow-right"></i>
                                </a>
                            @endif
                        </div>

                        <!-- Objectives Column -->
                        <div class="mega-menu-column">
                            <h6 class="mega-menu-title">
                                <i class="bi bi-bullseye"></i> Our Objectives
                            </h6>
                            @php
                                $objectives = \App\Models\Objective::active()->orderBy('order')->limit(6)->get();
                            @endphp
                            @if($objectives->count() > 0)
                                @foreach($objectives as $objective)
                                    <a href="{{ route('front.objective', $objective->slug) }}" class="mega-menu-item">
                                        <i class="bi bi-{{ $objective->icon ?? 'check-circle' }}"></i>
                                        <div>
                                            <strong>{{ $objective->title }}</strong>
                                            <small>{{ Str::limit($objective->description, 50) }}</small>
                                        </div>
                                    </a>
                                @endforeach
                            @endif
                        </div>

                        <!-- Custom Pages Column -->
                        <div class="mega-menu-column">
                            <h6 class="mega-menu-title">
                                <i class="bi bi-file-earmark-text"></i> Resources
                            </h6>
                            @if(isset($frontMenu) && $frontMenu->count() > 0)
                                @foreach($frontMenu as $menuItem)
                                    <a href="{{ route('front.page', $menuItem->slug) }}" class="mega-menu-item">
                                        <i class="bi bi-file-text"></i>
                                        <div>
                                            <strong>{{ $menuItem->title }}</strong>
                                        </div>
                                    </a>
                                @endforeach
                            @endif
                            <a href="{{ route('public.knowledge_base') }}" class="mega-menu-item">
                                <i class="bi bi-book"></i>
                                <div><strong>Knowledge Base</strong></div>
                            </a>
                            <a href="{{ route('jobs.public_index') }}" class="mega-menu-item">
                                <i class="bi bi-briefcase"></i>
                                <div><strong>Career Opportunities</strong></div>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
            
            <a href="{{ route('public.consultation') }}">Consultation</a>
            <a href="{{ route('public.orders') }}">Orders</a>
        </div>

        <!-- Mobile Menu Toggle -->
        <div class="mobile-menu-toggle" id="mobileMenuToggle">
            <span></span>
            <span></span>
            <span></span>
        </div>

        <!-- Auth Buttons -->
        <div class="auth-buttons">
            @if(auth()->check())
                <span class="user-name d-none d-md-inline">{{ auth()->user()->name }}</span>
                <a href="{{ url('account/dashboard') }}" class="btn btn-primary-custom btn-custom">Dashboard</a>
                
                <form id="logout-form" action="{{ route('logout') }}" method="POST" style="display: none;">
                    @csrf
                </form>
                <a href="#" onclick="event.preventDefault(); document.getElementById('logout-form').submit();" class="btn btn-outline-custom btn-custom">Logout</a>
            @else
                <a href="{{ url('login') }}" class="btn btn-outline-custom btn-custom">Log In</a>
                <a href="{{ url('register') }}" class="btn btn-primary-custom btn-custom">Join</a>
            @endif
        </div>
    </div>

    <!-- Mobile Navigation -->
    <div class="mobile-nav" id="mobileNav">
        <a href="/">Home</a>
        
        <!-- Services Section -->
        <div class="mobile-menu-section">
            <div class="mobile-section-title">Our Services</div>
            @php
                $mobileServices = \App\Models\ServicePage::active()->orderBy('order')->get();
            @endphp
            @foreach($mobileServices as $service)
                <a href="{{ route('front.service', $service->slug) }}" class="mobile-submenu-item">
                    <i class="bi bi-{{ $service->icon ?? 'arrow-right' }}"></i> {{ $service->title }}
                </a>
            @endforeach
        </div>

        <!-- Objectives Section -->
        <div class="mobile-menu-section">
            <div class="mobile-section-title">Our Objectives</div>
            @php
                $mobileObjectives = \App\Models\Objective::active()->orderBy('order')->get();
            @endphp
            @foreach($mobileObjectives as $objective)
                <a href="{{ route('front.objective', $objective->slug) }}" class="mobile-submenu-item">
                    <i class="bi bi-{{ $objective->icon ?? 'check-circle' }}"></i> {{ $objective->title }}
                </a>
            @endforeach
        </div>

        <!-- Custom Pages -->
        @if(isset($frontMenu) && $frontMenu->count() > 0)
            <div class="mobile-menu-section">
                <div class="mobile-section-title">Resources</div>
                @foreach($frontMenu as $menuItem)
                    <a href="{{ route('front.page', $menuItem->slug) }}" class="mobile-submenu-item">
                        <i class="bi bi-file-text"></i> {{ $menuItem->title }}
                    </a>
                @endforeach
            </div>
        @endif

        <a href="{{ route('public.consultation') }}">Consultation</a>
        <a href="{{ route('public.orders') }}">Orders</a>
        <a href="{{ route('public.knowledge_base') }}">Knowledge Base</a>
        <a href="{{ route('jobs.public_index') }}">Career Opportunities</a>
    </div>
</nav>

<script>
// Mobile menu toggle
document.addEventListener('DOMContentLoaded', function() {
    const mobileMenuToggle = document.getElementById('mobileMenuToggle');
    const mobileNav = document.getElementById('mobileNav');
    const navbar = document.getElementById('mainNavbar');

    if (mobileMenuToggle) {
        mobileMenuToggle.addEventListener('click', function() {
            this.classList.toggle('active');
            mobileNav.classList.toggle('active');
        });
    }

    // Close mobile menu when clicking outside
    document.addEventListener('click', function(event) {
        if (!event.target.closest('.landing-navbar')) {
            mobileMenuToggle.classList.remove('active');
            mobileNav.classList.remove('active');
        }
    });

    // Navbar scroll effect
    window.addEventListener('scroll', function() {
        if (window.scrollY > 50) {
            navbar.classList.add('scrolled');
        } else {
            navbar.classList.remove('scrolled');
        }
    });

    // Close mobile menu when clicking a link
    const mobileLinks = mobileNav.querySelectorAll('a');
    mobileLinks.forEach(link => {
        link.addEventListener('click', function() {
            mobileMenuToggle.classList.remove('active');
            mobileNav.classList.remove('active');
        });
    });

    // Open mega menu by default on page load
    const megaMenuWrapper = document.querySelector('.mega-menu-wrapper');
    if (megaMenuWrapper) {
        // Add open class on page load
        setTimeout(() => {
            megaMenuWrapper.classList.add('open');
        }, 500);

        // Auto-close after 5 seconds
        setTimeout(() => {
            megaMenuWrapper.classList.remove('open');
        }, 5500);

        // Remove open class when user hovers (to allow normal hover behavior)
        megaMenuWrapper.addEventListener('mouseenter', function() {
            this.classList.remove('open');
        });
    }
});
</script>
