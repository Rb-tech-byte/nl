<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $form->title }} - Success</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/twitter-bootstrap/4.6.0/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <style>
        body { background: #f4f6f9; min-height: 100vh; display: flex; align-items: center; justify-content: center; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .success-card { max-width: 500px; width: 100%; padding: 0; background: #fff; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); overflow: hidden; text-align: center; }
        .success-header { background: #E8F5E9; padding: 40px 20px; }
        .success-icon { font-size: 60px; color: #4CAF50; margin-bottom: 0; animation: bounceIn 0.8s; }
        .success-body { padding: 40px 30px; }
        .success-title { font-size: 24px; color: #333; margin-bottom: 10px; font-weight: 600; }
        .success-message { color: #666; font-size: 16px; line-height: 1.5; margin-bottom: 30px; }
        .btn-home { background: #4CAF50; color: #fff; padding: 12px 30px; border-radius: 50px; text-decoration: none; font-weight: 500; transition: all 0.3s; display: inline-block; border: none; box-shadow: 0 4px 10px rgba(76, 175, 80, 0.3); }
        .btn-home:hover { background: #388E3C; transform: translateY(-2px); box-shadow: 0 6px 15px rgba(76, 175, 80, 0.4); color: white; }
        
        @keyframes bounceIn {
            0% { transform: scale(0); opacity: 0; }
            60% { transform: scale(1.1); opacity: 1; }
            80% { transform: scale(0.9); }
            100% { transform: scale(1); }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="d-flex justify-content-center">
            <div class="success-card">
                <div class="success-header">
                    <i class="fas fa-check-circle success-icon"></i>
                </div>
                <div class="success-body">
                    <h2 class="success-title">Submission Successful!</h2>
                    <p class="success-message">Thank you! Your response for <strong>"{{ $form->title }}"</strong> has been successfully recorded. We appreciate your time.</p>
                    
                    <a href="{{ url('/') }}" class="btn-home">
                        <i class="fas fa-home mr-2"></i> Return to Home
                    </a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
