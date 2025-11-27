<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="db.jsp" %>
<%
    request.setCharacterEncoding("UTF-8");

    String title = request.getParameter("title");
    String author = request.getParameter("author");
    String category = request.getParameter("category");
    String availableStr = request.getParameter("available");

    int rowsInserted = 0;
    PreparedStatement psInsert = null;
    PreparedStatement psSelect = null;
    ResultSet rs = null;
    String errorMsg = null;

    if (conn != null) {
        try {
            if (title != null && author != null && category != null && availableStr != null) {
                int available = Integer.parseInt(availableStr);

                String insertSql = "INSERT INTO books (title, author, category, available) VALUES (?, ?, ?, ?)";
                psInsert = conn.prepareStatement(insertSql);
                psInsert.setString(1, title);
                psInsert.setString(2, author);
                psInsert.setString(3, category);
                psInsert.setInt(4, available);

                rowsInserted = psInsert.executeUpdate();
            }

            String selectSql = "SELECT * FROM books";
            psSelect = conn.prepareStatement(selectSql);
            rs = psSelect.executeQuery();

        } catch (Exception e) {
            errorMsg = e.getMessage();
        }
    } else {
        errorMsg = "Database connection failed. Please check db.jsp and MySQL server.";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>All Books | Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, -apple-system, "Segoe UI", sans-serif; }

        body {
            min-height: 100vh;
            background: radial-gradient(circle at top, #1d4ed8, #020617 55%);
            display: flex;
            justify-content: center;
            align-items: flex-start;
            padding: 30px 16px;
            color: #e5e7eb;
        }

        .wrapper {
            width: 100%;
            max-width: 900px;
            background: rgba(15, 23, 42, 0.96);
            border-radius: 18px;
            padding: 22px 22px 16px;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.9);
        }

        .header {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            align-items: center;
            margin-bottom: 12px;
        }

        .header h2 {
            font-size: 20px;
        }

        .header small {
            font-size: 11px;
            color: #9ca3af;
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
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: white;
            box-shadow: 0 8px 18px rgba(22, 163, 74, 0.6);
        }

        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 12px 26px rgba(22, 163, 74, 0.7);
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

        .alert {
            padding: 10px 12px;
            border-radius: 10px;
            font-size: 12px;
            margin-bottom: 14px;
            border: 1px solid transparent;
        }

        .alert-success {
            background: rgba(22, 163, 74, 0.12);
            border-color: rgba(22, 163, 74, 0.7);
            color: #bbf7d0;
        }

        .alert-error {
            background: rgba(220, 38, 38, 0.12);
            border-color: rgba(239, 68, 68, 0.7);
            color: #fecaca;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 6px;
            font-size: 13px;
            overflow: hidden;
            border-radius: 12px;
        }

        thead {
            background: rgba(30, 64, 175, 0.9);
        }

        th, td {
            padding: 9px 10px;
            text-align: left;
            border-bottom: 1px solid rgba(30, 41, 59, 0.9);
        }

        th {
            font-weight: 600;
            color: #e5e7eb;
        }

        tbody tr:nth-child(even) {
            background: rgba(15, 23, 42, 0.85);
        }

        tbody tr:nth-child(odd) {
            background: rgba(15, 23, 42, 0.75);
        }

        tbody tr:hover {
            background: rgba(37, 99, 235, 0.18);
        }

        .empty-row td {
            text-align: center;
            font-style: italic;
            color: #9ca3af;
        }

        .footer-actions {
            display: flex;
            justify-content: space-between;
            margin-top: 14px;
            font-size: 11px;
            color: #9ca3af;
        }

        @media (max-width: 640px) {
            .header {
                flex-direction: column;
                align-items: flex-start;
            }
            table {
                font-size: 12px;
            }
        }
    </style>
</head>
<body>
<div class="wrapper">
    <div class="header">
        <div>
            <h2>All Books in Library</h2>
            <small>Records fetched from <strong>librarydb.books</strong> table</small>
        </div>
        <div>
            <a href="index.jsp" class="btn btn-ghost">← Home</a>
            <a href="addBook.jsp" class="btn btn-primary">➕ Add Book</a>
        </div>
    </div>

    <% if (rowsInserted > 0) { %>
    <div class="alert alert-success">
        ✅ Book saved successfully into the database.
    </div>
    <% } %>

    <% if (errorMsg != null) { %>
    <div class="alert alert-error">
        ⚠ Error: <%= errorMsg %>
    </div>
    <% } %>

    <table>
        <thead>
        <tr>
            <th style="width: 8%;">ID</th>
            <th style="width: 34%;">Title</th>
            <th style="width: 22%;">Author</th>
            <th style="width: 22%;">Category</th>
            <th style="width: 14%;">Available</th>
        </tr>
        </thead>
        <tbody>
        <%
            boolean hasRows = false;
            if (rs != null) {
                try {
                    while (rs.next()) {
                        hasRows = true;
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td><%= rs.getString("category") %></td>
            <td><%= rs.getInt("available") %></td>
        </tr>
        <%
            }
        } catch (Exception e) {
        %>
        <tr class="empty-row">
            <td colspan="5">Error while reading records: <%= e.getMessage() %></td>
        </tr>
        <%
                }
            }
            if (!hasRows && errorMsg == null) {
        %>
        <tr class="empty-row">
            <td colspan="5">No books found. Use "Add Book" to insert a new record.</td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <div class="footer-actions">
        <span>Total records are shown above.</span>
        <span>UI: JSP + CSS only</span>
    </div>
</div>

<%
    // cleanup
    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
    try { if (psInsert != null) psInsert.close(); } catch (Exception ignored) {}
    try { if (psSelect != null) psSelect.close(); } catch (Exception ignored) {}
    try { if (conn != null) conn.close(); } catch (Exception ignored) {}
%>
</body>
</html>
