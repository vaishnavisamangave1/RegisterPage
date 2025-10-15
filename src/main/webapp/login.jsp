<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Login Page</title>

  <!-- Bootstrap CSS (CDN link) -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    body {
      background: linear-gradient(135deg, #74ABE2, #5563DE);
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
    }

    .login-card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      width: 380px;
      padding: 30px;
      text-align: center;
    }

    .login-card h2 {
      margin-bottom: 25px;
      color: #333;
      font-weight: 600;
    }

    .form-control {
      border-radius: 10px;
      margin-bottom: 15px;
      padding: 12px;
      font-size: 15px;
    }

    .btn-login {
      width: 100%;
      background-color: #5563DE;
      border: none;
      border-radius: 10px;
      color: white;
      padding: 12px;
      font-size: 16px;
      font-weight: bold;
      transition: background 0.3s;
    }

    .btn-login:hover {
      background-color: #3945b1;
    }

    .footer-text {
      margin-top: 20px;
      color: #777;
      font-size: 14px;
    }
  </style>
</head>

<body>
  <div class="login-card">
    <h2>Welcome 👋</h2>
    <form action="LoginServlet" method="post">
      <input type="text" name="username" class="form-control" placeholder="Enter Username" required>
      <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
      <button type="submit" class="btn-login">Login</button>
    </form>
    <p class="footer-text">New user? <a href="register.jsp">Register here</a></p>
  </div>
</body>
</html>
