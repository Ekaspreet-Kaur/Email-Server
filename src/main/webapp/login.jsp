<!DOCTYPE html>
<html>
<head>
  <title>Login</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #e6f0ff; /* light pastel blue */
      display: flex;
      justify-content: center;
      align-items: center;
      height: 100vh;
      margin: 0;}
    .box {
      background: white;
      padding: 20px;
      border-radius: 8px;
      box-shadow: 1px 1px 5px #aaa;
      width: 280px;
      text-align: center;}
    h2 {
      color: #3366cc;
      margin-bottom: 15px;}
    input[type="email"],
    input[type="password"] {
      width: 100%;
      padding: 8px;
      margin: 8px 0;
      border: 1px solid #99bbff;
      border-radius: 4px;  }
    input[type="submit"] {
      background-color: #3366cc;
      color: white;
      border: none;
      padding: 10px;
      width: 100%;
      border-radius: 4px;cursor: pointer;font-size: 16px;  }
    input[type="submit"]:hover {
      background-color: #264d99;  }
    .message {
      margin: 10px 0;
      font-size: 14px;  }
    .success {
      color: green;
    } .error {
      color: red; }
    a {
      color: #3366cc;
      text-decoration: none;
      font-size: 14px;
    }
    a:hover {
      text-decoration: underline;
    } </style>
</head>
<body><div class="box">
  <h2>Login</h2><%
    String msg = request.getParameter("msg");
    String error = request.getParameter("error");
if ("registered".equals(msg)) { %>
      <div class="message success">Registration successful! Please login.</div>
  <% } else if ("invalid".equals(error)) { %>
      <div class="message error">Invalid email or password.</div>
  <% } else if ("register".equals(error)) { %>
      <div class="message error">User not found! Please register first.</div>
  <% } %>
  <form action="login" method="post">
    <input type="hidden" name="action" value="login" />
    <input type="email" name="email" placeholder="Email" required />
    <input type="password" name="password" placeholder="Password" required />
    <input type="submit" value="Login" />
  </form><p>New user? <a href="register.jsp">Register here</a></p></div></body></html>
