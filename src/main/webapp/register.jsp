<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Registration Page</title>

  <!-- Bootstrap CSS -->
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

    .register-card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
      width: 450px;
      padding: 30px;
    }

    .register-card h2 {
      text-align: center;
      color: #333;
      font-weight: 600;
      margin-bottom: 25px;
    }

    .form-control {
      border-radius: 10px;
      padding: 12px;
      margin-bottom: 15px;
      font-size: 15px;
    }

    .btn-register {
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

    .btn-register:hover {
      background-color: #3945b1;
    }

    .footer-text {
      text-align: center;
      margin-top: 15px;
      font-size: 14px;
      color: #777;
    }
  </style>
</head>

<body>
  <div class="register-card">
    <h2>Student Registration</h2>
    <form action="RegisterServlet" method="post">
      <input type="text" name="name" class="form-control" placeholder="Full Name" required>
      <input type="text" name="course" class="form-control" placeholder="Course Name" required>
      <input type="email" name="email" class="form-control" placeholder="Email Address" required>

      <label><b>Gender:</b></label><br>
      <div class="form-check form-check-inline">
        <input class="form-check-input" type="radio" name="gender" id="male" value="Male" required>
        <label class="form-check-label" for="male">Male</label>
      </div>
      <div class="form-check form-check-inline">
        <input class="form-check-input" type="radio" name="gender" id="female" value="Female">
        <label class="form-check-label" for="female">Female</label>
      </div>

      <br><br>
      <button type="submit" class="btn-register">Register</button>
    </form>

    <p class="footer-text">Already registered? <a href="login.jsp">Login here</a></p>
  </div>
</body>
</html>
