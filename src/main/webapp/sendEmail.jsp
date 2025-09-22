<%@ page import="java.util.List" %>
<%@ page import="javax.servlet.http.HttpSession" %> <!-- Only if Message.java is in default (no) package -->
<%@ page import="com.projectemailserver.model.Message" %>
<%
    if (session == null || session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;  }
%><!DOCTYPE html>
<html>
<head>
    <title>Send Email</title>
    <style> body {
            font-family: Arial, sans-serif;  background-color: #f4f8fb;  margin: 20px auto; max-width: 800px;
        }      h2 {
            color: #2c3e50;  }
        form { background: #ffffff;
            padding: 20px; border-radius: 10px;  box-shadow: 0 0 10px #ccc;   }
        input[type="text"], input[type="number"], textarea {
            width: 100%;
            padding: 10px;
            margin: 8px 0;
            border-radius: 5px;
            border: 1px solid #ccc;   }
        input[type="submit"] {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;   }
        .message {
            background: #ecf0f1;  padding: 10px;    margin-top: 10px;    border-radius: 5px;
        }    hr {
            border: 0;
            border-top: 1px solid #bdc3c7;
        }
    </style></head><body>
    <% String success = (String) request.getAttribute("success"); %>
    <% if (success != null) { %>
        <div style="background-color: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 10px;">
            <%= success %>
        </div>
        <script>   setTimeout(() => {
                document.querySelector('div').style.display = 'none';
            }, 3000); // hides message after 3 seconds
        </script>  <% } %>
<h2>Compose Email</h2>
<form action="sendEmail" method="post">
    Receiver User ID: <input type="number" name="receiver_id" required /><br>
    Subject: <input type="text" name="subject" /><br>
    Message:<br>
    <textarea name="message_body" rows="5" cols="50"></textarea><br>
    <input type="submit" value="Send" />
</form><h2>Inbox</h2>
<% List<Message> inboxMessages = (List<Message>) request.getAttribute("inboxMessages");
    if (inboxMessages == null || inboxMessages.isEmpty()) {
%> <p>No messages.</p>
<%  } else {
        for (Message msg : inboxMessages) {%>  <div class="message">
        <p><strong>From:</strong> <%= msg.getSenderEmail() %></p>
        <p><strong>Subject:</strong> <%= msg.getSubject() %></p>
        <p><strong>Message:</strong> <%= msg.getMessageBody() %></p>
        <p><em><%= msg.getTimestamp() %></em></p>  </div>  <hr/><%      }   }%><br><a href="logout.jsp">Logout</a></body></html>
