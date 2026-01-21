<style>
    /* Footer & CTA Styles */
    .footer-section {
        background: #4D5892; /* User specified Purple/Indigo */
        color: #FFFFFF;      /* User specified White text */
        padding-top: 80px;
        padding-bottom: 30px;
        position: relative;
    }
    
    .footer-cta-box {
        text-align: center;
        margin-bottom: 60px;
        padding-bottom: 60px;
        border-bottom: 1px solid rgba(255,255,255,0.2);
    }
    
    .footer-title {
        color: #FFFFFF;
        font-weight: 700;
        margin-bottom: 24px;
        font-size: 1.1rem;
    }
    
    .footer-link {
        color: #FFFFFF;
        text-decoration: none;
        display: block;
        margin-bottom: 12px;
        transition: all 0.3s ease;
        opacity: 0.9;
    }
    
    .footer-link:hover {
        color: #DC141A; /* Red hover effect */
        text-decoration: none;
        transform: translateX(5px);
        opacity: 1;
    }
    
    .footer-logo {
        height: 45px;
        margin-bottom: 20px;
        background: white; 
        padding: 5px;
        border-radius: 8px;
    }
    
    .social-icons-gap a {
        margin-right: 15px;
        font-size: 1.3rem;
        color: #DC141A; /* User specified Red for icons */
        transition: all 0.3s;
        background: white;
        width: 36px;
        height: 36px;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        border-radius: 50%;
    }
    
    .social-icons-gap a:hover {
        background: #DC141A;
        color: white;
        transform: translateY(-2px);
    }
    
    .contact-item {
        display: flex;
        align-items: flex-start;
        margin-bottom: 16px;
    }
    
    .contact-item i {
        margin-right: 15px;
        margin-top: 5px;
        color: #DC141A; /* User specified Red for icons */
        width: 30px;
        height: 30px;
        background: white;
        border-radius: 50%;
        text-align: center;
        line-height: 30px;
        font-size: 1.1rem;
        display: flex; /* proper centering */
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    
    /* Floating WhatsApp Button */
    .floating-whatsapp {
        position: fixed;
        bottom: 30px;
        right: 30px;
        width: 60px;
        height: 60px;
        background-color: #25d366;
        color: white;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 32px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.3);
        z-index: 1000;
        transition: all 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
    }
    
    .floating-whatsapp:hover {
        transform: scale(1.1);
        color: white;
        text-decoration: none;
        box-shadow: 0 10px 25px rgba(37, 211, 102, 0.4);
    }
</style>

<footer class="footer-section">
    <div class="container">
        
        <!-- Call to Action Section -->
        <div class="footer-cta-box">
            <h2 class="text-white font-weight-bold mb-3">Ready to Excel in Your Research?</h2>
            <p class="mb-4 text-white-50">Join students who have transformed their academic journey with our expert guidance.</p>
            <div>
                <a href="{{ url('register') }}" class="btn btn-light rounded-pill px-4 py-2 font-weight-bold mr-3 shadow-sm">
                    <i class="fas fa-rocket mr-2"></i> Get Started Free
                </a>
                <a href="https://wa.me/{{ preg_replace('/[^0-9]/', '', global_setting()->company_phone) }}" class="btn btn-outline-light rounded-pill px-4 py-2 font-weight-bold">
                    <i class="fab fa-whatsapp mr-2"></i> Chat with Us
                </a>
            </div>
        </div>

        <!-- Main Content -->
        <div class="row">
            <!-- Brand Column -->
            <div class="col-lg-4 mb-5 mb-lg-0">
                <img src="{{ global_setting()->logo_url }}" alt="{{ global_setting()->global_app_name }}" class="footer-logo">
                <p class="mb-4 pr-lg-5">{{ global_setting()->global_app_name }} is your trusted partner in academic excellence. We provide comprehensive research support to help you achieve your goals.</p>
                <div class="social-icons-gap">
                    <a href="https://wa.me/{{ preg_replace('/[^0-9]/', '', global_setting()->company_phone) }}" target="_blank"><i class="fab fa-whatsapp"></i></a>
                    <a href="mailto:{{ global_setting()->company_email }}"><i class="far fa-envelope"></i></a>
                    <a href="tel:{{ global_setting()->company_phone }}"><i class="fas fa-phone-alt"></i></a>
                    @if(global_setting()->website)
                    <a href="{{ global_setting()->website }}" target="_blank"><i class="fas fa-globe"></i></a>
                    @endif
                </div>
            </div>

            <!-- Services Column -->
            <div class="col-lg-2 col-md-4 mb-4 mb-md-0">
                <h5 class="footer-title">Services</h5>
                <ul class="list-unstyled">
                    <li><a href="#" class="footer-link">Research Titles</a></li>
                    <li><a href="#" class="footer-link">Proposal Writing</a></li>
                    <li><a href="#" class="footer-link">Data Analysis</a></li>
                    <li><a href="#" class="footer-link">Objectives</a></li>
                    <li><a href="#" class="footer-link">Consultation</a></li>
                </ul>
            </div>

            <!-- Quick Links Column -->
            <div class="col-lg-2 col-md-4 mb-4 mb-md-0">
                <h5 class="footer-title">Quick Links</h5>
                <ul class="list-unstyled">
                    <li><a href="{{ url('login') }}" class="footer-link">Login</a></li>
                    <li><a href="{{ url('register') }}" class="footer-link">Register</a></li>
                    <li><a href="#" class="footer-link">Pricing</a></li>
                    <li><a href="#" class="footer-link">About Us</a></li>
                    <li><a href="#" class="footer-link">Contact</a></li>
                </ul>
            </div>

            <!-- Contact Column -->
            <div class="col-lg-4 col-md-4">
                <h5 class="footer-title">Contact Us</h5>
                <div class="contact-item">
                    <i class="fab fa-whatsapp"></i>
                    <span>{{ global_setting()->company_phone }}</span>
                </div>
                <div class="contact-item">
                    <i class="far fa-envelope"></i>
                    <span>{{ global_setting()->company_email }}</span>
                </div>
                <div class="contact-item">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>{{ global_setting()->address }}</span>
                </div>
            </div>
        </div>

        <!-- Copyright -->
        <div class="border-top border-secondary pt-4 mt-5 d-flex flex-column flex-md-row justify-content-between align-items-center">
             <div class="small mb-2 mb-md-0">
                 &copy; {{ date('Y') }} {{ global_setting()->global_app_name }}. All rights reserved.
             </div>
             <div class="small">
                 Made with <i class="fas fa-heart text-danger mx-1"></i> in Tanzania
             </div>
        </div>
    </div>
</footer>

<!-- Floating WhatsApp Button -->
<a href="https://wa.me/{{ preg_replace('/[^0-9]/', '', global_setting()->company_phone) }}" class="floating-whatsapp" target="_blank" title="Chat on WhatsApp">
    <i class="fab fa-whatsapp"></i>
</a>
