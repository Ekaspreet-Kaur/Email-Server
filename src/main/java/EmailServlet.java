import com.projectemailserver.model.Message;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
@WebServlet("/sendEmail")
public class EmailServlet extends HttpServlet {
    // Database connection details
    private final String jdbcURL = "jdbc:mysql://localhost:3306/emailserverdb";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "MySQL123";
    @Override protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("user_id");
        String userEmail = getEmailFromUserId(userId);
        List<Message> inboxMessages = fetchInboxMessages(userEmail);
        request.setAttribute("inboxMessages", inboxMessages);
        request.getRequestDispatcher("sendEmail.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        int senderId = (Integer) session.getAttribute("user_id");
        String senderEmail = getEmailFromUserId(senderId);
        int receiverId = Integer.parseInt(request.getParameter("receiver_id"));
        String receiverEmail = getEmailFromUserId(receiverId);
        String subject = request.getParameter("subject");
        String messageBody = request.getParameter("message_body");
        saveMessage(senderEmail, receiverEmail, subject, messageBody);
        request.setAttribute("success", "Message sent successfully!");
        List<Message> inboxMessages = fetchInboxMessages(senderEmail);
        request.setAttribute("inboxMessages", inboxMessages);
        RequestDispatcher dispatcher = request.getRequestDispatcher("sendEmail.jsp");
        dispatcher.forward(request, response);
    }
    private String getEmailFromUserId(int userId) {
        String email = null;
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
             PreparedStatement ps = conn.prepareStatement("SELECT email FROM users WHERE user_id = ?")) {
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                email = rs.getString("email");
            }} catch (SQLException e) {
            e.printStackTrace();
        }return email;
    }
    private List<Message> fetchInboxMessages(String userEmail) {
        List<Message> messages = new ArrayList<>();
        String sql = "SELECT u.email AS sender_email, e.subject, e.message_body, e.timestamp " +
                "FROM emails e JOIN users u ON e.sender_id = u.user_id " +
                "WHERE e.receiver_id = (SELECT user_id FROM users WHERE email = ?) " +
                "ORDER BY e.timestamp DESC";
        try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userEmail);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Message msg = new Message();
                msg.setSenderEmail(rs.getString("sender_email"));
                msg.setSubject(rs.getString("subject"));
                msg.setMessageBody(rs.getString("message_body"));
                msg.setTimestamp(rs.getTimestamp("timestamp").toString());
                messages.add(msg);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return messages;
    }
    private void saveMessage(String senderEmail, String receiverEmail, String subject, String messageBody) {
    String sql = "INSERT INTO emails (sender_id, receiver_id, subject, message_body) VALUES " +
            "((SELECT user_id FROM users WHERE email = ?), (SELECT user_id FROM users WHERE email = ?), ?, ?)";
    try (Connection conn = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
         PreparedStatement ps = conn.prepareStatement(sql)) {
        ps.setString(1, senderEmail);
        ps.setString(2, receiverEmail);
        ps.setString(3, subject);
        ps.setString(4, messageBody);
        ps.executeUpdate();} catch (SQLException e) {e.printStackTrace();}}}

