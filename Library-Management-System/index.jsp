<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Library Management System</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif; }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            display: flex;
            justify-content: center;
            align-items: center;
            color: #f9fafb;
        }

        .container {
            width: 100%;
            max-width: 520px;
            background: rgba(15, 23, 42, 0.9);
            border-radius: 18px;
            padding: 28px 28px 22px;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.75);
        }

        .title-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 4px;
        }

        .logo-circle {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            background: radial-gradient(circle at 30% 20%, #fbbf24, #f97316);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        h1 {
            font-size: 22px;
            font-weight: 650;
        }

        .subtitle {
            font-size: 13px;
            color: #e5e7eb;
            opacity: 0.8;
            margin-bottom: 18px;
        }

        .pill {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 11px;
            color: #bbf7d0;
            background: rgba(22, 163, 74, 0.1);
            border: 1px solid rgba(34, 197, 94, 0.5);
            padding: 4px 10px;
            border-radius: 999px;
            margin-bottom: 22px;
        }

        .pill-dot {
            width: 7px;
            height: 7px;
            border-radius: 50%;
            background: #22c55e;
            box-shadow: 0 0 6px #22c55e;
        }

        .actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-bottom: 18px;
        }

        .btn {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 8px;
            text-decoration: none;
            border-radius: 999px;
            padding: 11px 16px;
            font-size: 14px;
            font-weight: 550;
            border: 1px solid transparent;
            transition: all 0.18s ease;
            cursor: pointer;
        }

        .btn-primary {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
            box-shadow: 0 12px 25px rgba(37, 99, 235, 0.45);
        }

        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 16px 32px rgba(37, 99, 235, 0.55);
        }

        .btn-secondary {
            background: rgba(15, 23, 42, 0.9);
            color: #e5e7eb;
            border-color: rgba(148, 163, 184, 0.6);
        }

        .btn-secondary:hover {
            background: rgba(30, 64, 175, 0.45);
            border-color: #60a5fa;
        }

        .btn-icon {
            font-size: 16px;
        }

        .meta-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 6px;
            font-size: 11px;
            color: #9ca3af;
        }

        .meta-tag {
            padding: 4px 9px;
            border-radius: 999px;
            border: 1px dashed rgba(148, 163, 184, 0.7);
        }

        .credit {
            margin-top: 6px;
            text-align: right;
            font-size: 10px;
            color: #6b7280;
        }

        .credit span {
            color: #e5e7eb;
        }

        @media (max-width: 480px) {
            .container {
                margin: 12px;
                padding: 22px 18px 18px;
            }
        }
    </style>
</head>
<body>
<div class="container">
    <div class="title-row">
        <div class="logo-circle">📚</div>
        <div>
            <h1>Library Management System</h1>
        </div>
    </div>
    <p class="subtitle">Add, track and manage books using JSP, JDBC &amp; MySQL.</p>

    <div class="pill">
        <span class="pill-dot"></span>
        Connected to local database project
    </div>

    <div class="actions">
        <a class="btn btn-primary" href="addBook.jsp">
            <span class="btn-icon">➕</span>
            <span>Add New Book</span>
        </a>

        <a class="btn btn-secondary" href="saveAndShowBooks.jsp">
            <span class="btn-icon">📄</span>
            <span>View All Books</span>
        </a>

        <a class="btn btn-secondary" href="issueBook.jsp">
            <span class="btn-icon">📘</span>
            <span>Issue Book</span>
        </a>
    </div>

    <div class="meta-row">
        <div class="meta-tag">Mini Project • JSP + JDBC</div>
        <div>MySQL: <strong>librarydb</strong></div>
    </div>

    <div class="credit">
        Designed by <span>You</span>
    </div>
</div>
</body>
</html>
