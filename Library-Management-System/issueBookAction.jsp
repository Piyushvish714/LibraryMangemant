<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="db.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");

    String studentName = request.getParameter("student_name");
    String bookIdStr   = request.getParameter("book_id");
    String issueDate   = request.getParameter("issue_date");

    boolean success = false;
    String errorMsg = null;

    PreparedStatement psCheck = null;
    PreparedStatement psIssue = null;
    PreparedStatement psUpdateBook = null;
    ResultSet rs = null;

    if (conn != null) {
        try {
            int bookId = Integer.parseInt(bookIdStr);

            // 1. Check if book exists and is available
            String checkSql = "SELECT available, title FROM books WHERE id = ?";
            psCheck = conn.prepareStatement(checkSql);
            psCheck.setInt(1, bookId);
            rs = psCheck.executeQuery();

            int available = 0;
            String bookTitle = null;

            if (rs.next()) {
                available = rs.getInt("available");
                bookTitle = rs.getString("title");
            } else {
                errorMsg = "No book found with the given Book ID.";
            }

            if (errorMsg == null) {
                if (available > 0) {
                    // 2. Insert into issue_books
                    String issueSql = "INSERT INTO issue_books (student_name, book_id, issue_date, status) VALUES (?, ?, ?, 'issued')";
                    psIssue = conn.prepareStatement(issueSql);
                    psIssue.setString(1, studentName);
                    psIssue.setInt(2, bookId);
                    psIssue.setString(3, issueDate);
                    psIssue.executeUpdate();

                    // 3. Decrease available in books
                    String updateSql = "UPDATE books SET available = available - 1 WHERE id = ?";
                    psUpdateBook = conn.prepareStatement(updateSql);
                    psUpdateBook.setInt(1, bookId);
                    psUpdateBook.executeUpdate();

                    success = true;
                } else {
                    errorMsg = "Book is not available (no copies left).";
                }
            }
        } catch (Exception e) {
            errorMsg = e.getMessage();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (psCheck != null) psCheck.close(); } catch (Exception ignored) {}
            try { if (psIssue != null) psIssue.close(); } catch (Exception ignored) {}
            try { if (psUpdateBook != null) psUpdateBook.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    } else {
        errorMsg = "Database connection failed. Please check db.jsp and MySQL.";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Issue Book Result | Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, -apple-system, "Segoe UI", sans-serif; }
        body {
            min-height: 100vh;
            background: radial-gradient(circle at top, #1d4ed8, #020617 55%);
            display: flex;
            justify-content: center;
            align-items: center;
            color: #e5e7eb;
        }
        .card {
            width: 100%;
            max-width: 520px;
            background: rgba(15, 23, 42, 0.96);
            border-radius: 18px;
            padding: 24px 24px 18px;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.9);
        }
        h2 { font-size: 20px; margin-bottom: 8px; }
        .msg {
            padding: 10px 12px;
            border-radius: 10px;
            font-size: 13px;
            margin-bottom: 16px;
            border: 1px solid transparent;
        }
        .success {
            background: rgba(22, 163, 74, 0.12);
            border-color: rgba(22, 163, 74, 0.7);
            color: #bbf7d0;
        }
        .error {
            background: rgba(220, 38, 38, 0.12);
            border-color: rgba(239, 68, 68, 0.7);
            color: #fecaca;
        }
        .actions {
            display: flex;
            justify-content: flex-end;
            gap: 8px;
            margin-top: 6px;
        }
        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 8px 14px;
            border-radius: 999px;
            border: 1px solid transparent;
            font-size: 12px;
            font-weight: 550;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.18s ease;
        }
        .btn-primary {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
            box-shadow: 0 8px 18px rgba(37, 99, 235, 0.6);
        }
        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 12px 26px rgba(37, 99, 235, 0.7);
        }
        .btn-ghost {
            background: transparent;
            color: #e5e7eb;
            border-color: rgba(148, 163, 184, 0.7);
        }
        .btn-ghost:hover {
            background: rgba(30, 64, 175, 0.4);
            border-color: #60a5fa;
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Issue Book Result</h2>

    <% if (success) { %>
    <div class="msg success">
        ✅ Book issued successfully to <strong><%= studentName %></strong>.
    </div>
    <% } else { %>
    <div class="msg error">
        ⚠ Could not issue book.<br/>
        <%= (errorMsg != null ? errorMsg : "Unknown error.") %>
    </div>
    <% } %>

    <div class="actions">
        <a href="issueBook.jsp" class="btn btn-ghost">Issue Another</a>
        <a href="saveAndShowBooks.jsp" class="btn btn-primary">View All Books</a>
    </div>
</div>
</body>
</html>
