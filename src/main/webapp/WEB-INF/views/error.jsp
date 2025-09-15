<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap" rel="stylesheet">
    
    <!-- Custom Styling -->
    <style>
        body {
            background-color: #94BBE9;
            font-family: 'Inter', sans-serif;
            color: #000;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .container {
            background: #fff;
            border-radius: 16px;
            padding: 30px;
            max-width: 600px;
            width: 100%;
            border: 2px solid #000;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        }

        h2 {
            font-weight: 700;
            margin-bottom: 20px;
            text-align: center;
        }

        .alert {
            font-size: 16px;
            font-weight: 500;
        }

        .btn-primary {
            background-color: #000;
            border: none;
            font-weight: 600;
            width: 100%;
            padding: 12px;
            border-radius: 10px;
            font-size: 16px;
        }

        .btn-primary:hover {
            background-color: #333;
        }
    </style>
</head>
<body class="p-4">
<div class="container">
    <h2>Error</h2>
    <div class="alert alert-danger">
        <p>${error}</p>
    </div>
    <a href="${pageContext.request.contextPath}/" class="btn btn-primary">Home</a>
</div>
</body>
</html>
