@extends('layouts.landing')

@push('styles')
<style>
    /* ========== SERVICES PAGE STYLES ========== */
    
    /* Hero Section */
    .services-hero {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 100px 0 120px;
        position: relative;
        overflow: hidden;
    }

    .services-hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        bottom: 0;
        background: url('data:image/svg+xml,<svg width="100" height="100" xmlns="http://www.w3.org/2000/svg"><circle cx="50" cy="50" r="2" fill="rgba(255,255,255,0.1)"/></svg>');
        opacity: 0.3;
    }

    .services-hero h1 {
        font-size: clamp(36px, 5vw, 56px);
        font-weight: 800;
        margin-bottom: 20px;
        position: relative;
        z-index: 2;
    }

    .services-hero p {
        font-size: clamp(18px, 2vw, 22px);
        opacity: 0.95;
        max-width: 700px;
        margin: 0 auto 40px;
        position: relative;
        z-index: 2;
    }

    /* Filter Section */
    .filter-section {
        background: white;
        padding: 30px 0;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        margin-top: -60px;
        position: relative;
        z-index: 10;
        border-radius: 20px;
    }

    .filter-input {
        padding: 14px 20px;
        border: 2px solid #e2e8f0;
        border-radius: 12px;
        font-size: 15px;
        transition: all 0.3s ease;
        width: 100%;
    }

    .filter-input:focus {
        outline: none;
        border-color: #667eea;
        box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
    }

    .filter-select {
        padding: 14px 20px;
        border: 2px solid #e2e8f0;
        border-radius: 12px;
        font-size: 15px;
        transition: all 0.3s ease;
        width: 100%;
        background: white;
        cursor: pointer;
    }

    .filter-select:focus {
        outline: none;
        border-color: #667eea;
    }

    /* Services Grid */
    .services-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 30px;
        padding: 60px 0;
    }

    /* Service Card */
    .service-card {
        background: white;
        border-radius: 20px;
        overflow: hidden;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        transition: all 0.3s ease;
        border: 2px solid transparent;
        height: 100%;
        display: flex;
        flex-direction: column;
    }

    .service-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 20px 50px rgba(102, 126, 234, 0.2);
        border-color: #667eea;
    }

    .service-card-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 40px 30px;
        text-align: center;
        position: relative;
    }

    .service-icon {
        width: 80px;
        height: 80px;
        background: rgba(255,255,255,0.2);
        border-radius: 50%;
        display: inline-flex;
        align-items: center;
        justify-content: center;
        font-size: 36px;
        color: white;
        margin-bottom: 20px;
        backdrop-filter: blur(10px);
    }

    .service-category {
        display: inline-block;
        background: rgba(255,255,255,0.2);
        color: white;
        padding: 6px 16px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .service-card-body {
        padding: 30px;
        flex: 1;
        display: flex;
        flex-direction: column;
    }

    .service-title {
        font-size: 24px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 16px;
    }

    .service-description {
        color: #718096;
        line-height: 1.6;
        margin-bottom: 24px;
        flex: 1;
    }

    .service-features {
        list-style: none;
        padding: 0;
        margin: 0 0 24px 0;
    }

    .service-features li {
        padding: 8px 0;
        color: #4a5568;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .service-features li i {
        color: #48bb78;
        font-size: 16px;
    }

    .service-card-footer {
        padding: 0 30px 30px;
        border-top: 1px solid #e2e8f0;
        padding-top: 24px;
    }

    .service-price {
        display: flex;
        align-items: baseline;
        gap: 8px;
        margin-bottom: 20px;
    }

    .price-amount {
        font-size: 32px;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .price-currency {
        font-size: 18px;
        color: #718096;
        font-weight: 600;
    }

    .btn-book-now {
        width: 100%;
        padding: 14px 28px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        transition: all 0.3s ease;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-book-now:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        color: white;
        text-decoration: none;
    }

    .btn-view-details {
        width: 100%;
        padding: 14px 28px;
        background: white;
        color: #667eea;
        border: 2px solid #667eea;
        border-radius: 12px;
        font-weight: 700;
        font-size: 16px;
        transition: all 0.3s ease;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        margin-bottom: 12px;
    }

    .btn-view-details:hover {
        background: #667eea;
        color: white;
        text-decoration: none;
    }

    /* Empty State */
    .empty-services {
        text-align: center;
        padding: 80px 20px;
    }

    .empty-services i {
        font-size: 80px;
        color: #cbd5e0;
        margin-bottom: 24px;
    }

    .empty-services h3 {
        font-size: 28px;
        font-weight: 700;
        color: #2d3748;
        margin-bottom: 12px;
    }

    .empty-services p {
        color: #718096;
        font-size: 18px;
    }

    /* Stats Section */
    .stats-section {
        background: #f7fafc;
        padding: 60px 0;
    }

    .stat-box {
        text-align: center;
        padding: 30px;
    }

    .stat-number {
        font-size: 48px;
        font-weight: 800;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 8px;
    }

    .stat-label {
        color: #718096;
        font-size: 16px;
        font-weight: 600;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .services-hero {
            padding: 60px 0 80px;
        }

        .filter-section {
            margin-top: -40px;
            padding: 20px;
        }

        .services-grid {
            grid-template-columns: 1fr;
            gap: 20px;
            padding: 40px 0;
        }

        .service-card-header {
            padding: 30px 20px;
        }

        .service-card-body {
            padding: 20px;
        }

        .service-card-footer {
            padding: 0 20px 20px;
        }
    }

    /* Loading Animation */
    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .service-card {
        animation: fadeInUp 0.6s ease-out;
    }

    .service-card:nth-child(1) { animation-delay: 0.1s; }
    .service-card:nth-child(2) { animation-delay: 0.2s; }
    .service-card:nth-child(3) { animation-delay: 0.3s; }
    .service-card:nth-child(4) { animation-delay: 0.4s; }
    .service-card:nth-child(5) { animation-delay: 0.5s; }
    .service-card:nth-child(6) { animation-delay: 0.6s; }
</style>
@endpush

@section('content')

<!-- Hero Section -->
<section class="services-hero">
    <div class="container text-center">
        <h1>Our Products & Services</h1>
        <p>Professional products and services for your academic and research needs. Order now and get started!</p>
    </div>
</section>

<!-- Filter Section -->
<div class="container">
    <div class="filter-section">
        <div class="row align-items-center">
            <div class="col-md-5 mb-3 mb-md-0">
                <input type="text" class="filter-input" id="search-services" placeholder="Search services...">
            </div>
            <div class="col-md-3 mb-3 mb-md-0">
                <select class="filter-select" id="filter-category">
                    <option value="">All Categories</option>
                    <option value="research">Research</option>
                    <option value="writing">Writing</option>
                    <option value="analysis">Data Analysis</option>
                    <option value="consultation">Consultation</option>
                </select>
            </div>
            <div class="col-md-4">
                <select class="filter-select" id="sort-services">
                    <option value="name">Sort by Name</option>
                    <option value="price-low">Price: Low to High</option>
                    <option value="price-high">Price: High to Low</option>
                </select>
            </div>
        </div>
    </div>
</div>

<!-- Services Grid -->
<section>
    <div class="container">
        @if($products->count() > 0)
            <div class="services-grid" id="services-container">
                @foreach($products as $product)
                    <div class="service-card" data-category="{{ strtolower($product->category->category_name ?? 'general') }}" data-price="{{ $product->price }}" data-name="{{ $product->name }}">
                        <div class="service-card-header">
                            <div class="service-icon">
                                <i class="fas fa-briefcase"></i>
                            </div>
                            <span class="service-category">{{ $product->category->category_name ?? 'Service' }}</span>
                        </div>
                        
                        <div class="service-card-body">
                            <h3 class="service-title">{{ $product->name }}</h3>
                            <p class="service-description">{{ Str::limit($product->description, 150) }}</p>
                            
                            @if($product->description && strlen($product->description) > 150)
                                <ul class="service-features">
                                    <li><i class="fas fa-check-circle"></i> Professional Quality</li>
                                    <li><i class="fas fa-check-circle"></i> Timely Delivery</li>
                                    <li><i class="fas fa-check-circle"></i> Expert Support</li>
                                </ul>
                            @endif
                        </div>
                        
                        <div class="service-card-footer">
                            <div class="service-price">
                                <span class="price-currency">TZS</span>
                                <span class="price-amount">{{ number_format($product->price, 0) }}</span>
                            </div>
                            
                            @auth
                                <a href="{{ route('orders.create', ['product_id' => $product->id]) }}" class="btn-book-now">
                                    <i class="fas fa-shopping-cart"></i>
                                    <span>Order Now</span>
                                </a>
                            @else
                                <a href="{{ route('login') }}" class="btn-book-now">
                                    <i class="fas fa-sign-in-alt"></i>
                                    <span>Login to Order</span>
                                </a>
                            @endauth
                        </div>
                    </div>
                @endforeach
            </div>
        @else
            <div class="empty-services">
                <i class="fas fa-box-open"></i>
                <h3>No Services Available</h3>
                <p>We're currently updating our services. Please check back soon!</p>
            </div>
        @endif
    </div>
</section>

<!-- Stats Section -->
<section class="stats-section">
    <div class="container">
        <div class="row">
            <div class="col-md-3 col-6">
                <div class="stat-box">
                    <div class="stat-number">500+</div>
                    <div class="stat-label">Happy Clients</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-box">
                    <div class="stat-number">1000+</div>
                    <div class="stat-label">Projects Completed</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-box">
                    <div class="stat-number">98%</div>
                    <div class="stat-label">Success Rate</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-box">
                    <div class="stat-number">24/7</div>
                    <div class="stat-label">Support Available</div>
                </div>
            </div>
        </div>
    </div>
</section>

@endsection

@push('scripts')
<script>
    // Search functionality
    document.getElementById('search-services').addEventListener('input', function(e) {
        const searchTerm = e.target.value.toLowerCase();
        filterServices();
    });

    // Category filter
    document.getElementById('filter-category').addEventListener('change', function() {
        filterServices();
    });

    // Sort functionality
    document.getElementById('sort-services').addEventListener('change', function(e) {
        sortServices(e.target.value);
    });

    function filterServices() {
        const searchTerm = document.getElementById('search-services').value.toLowerCase();
        const category = document.getElementById('filter-category').value.toLowerCase();
        const cards = document.querySelectorAll('.service-card');

        cards.forEach(card => {
            const name = card.dataset.name.toLowerCase();
            const cardCategory = card.dataset.category.toLowerCase();
            
            const matchesSearch = name.includes(searchTerm);
            const matchesCategory = !category || cardCategory.includes(category);

            if (matchesSearch && matchesCategory) {
                card.style.display = 'flex';
            } else {
                card.style.display = 'none';
            }
        });
    }

    function sortServices(sortBy) {
        const container = document.getElementById('services-container');
        const cards = Array.from(container.querySelectorAll('.service-card'));

        cards.sort((a, b) => {
            if (sortBy === 'name') {
                return a.dataset.name.localeCompare(b.dataset.name);
            } else if (sortBy === 'price-low') {
                return parseFloat(a.dataset.price) - parseFloat(b.dataset.price);
            } else if (sortBy === 'price-high') {
                return parseFloat(b.dataset.price) - parseFloat(a.dataset.price);
            }
        });

        cards.forEach(card => container.appendChild(card));
    }
</script>
@endpush
