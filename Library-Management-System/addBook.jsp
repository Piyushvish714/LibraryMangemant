<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Book | Library</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, -apple-system, "Segoe UI", sans-serif; }

        body {
            min-height: 100vh;
            background: linear-gradient(135deg, #0f172a, #1d4ed8);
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
            padding: 26px 26px 20px;
            box-shadow: 0 18px 40px rgba(15, 23, 42, 0.85);
        }

        h2 {
            font-size: 20px;
            margin-bottom: 4px;
        }

        .subtitle {
            font-size: 12px;
            color: #9ca3af;
            margin-bottom: 18px;
        }

        .form-row {
            margin-bottom: 14px;
        }

        label {
            display: block;
            font-size: 13px;
            margin-bottom: 5px;
            color: #e5e7eb;
        }

        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 9px 11px;
            border-radius: 10px;
            border: 1px solid rgba(148, 163, 184, 0.7);
            background: rgba(15, 23, 42, 0.85);
            color: #e5e7eb;
            font-size: 13px;
            outline: none;
            transition: border 0.15s ease, box-shadow 0.15s ease, background 0.15s ease;
        }

        input[type="text"]:focus,
        input[type="number"]:focus {
            border-color: #60a5fa;
            box-shadow: 0 0 0 1px rgba(37, 99, 235, 0.6);
            background: rgba(15, 23, 42, 1);
        }

        .actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 12px;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            padding: 9px 18px;
            border-radius: 999px;
            border: 1px solid transparent;
            font-size: 13px;
            font-weight: 550;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.18s ease;
        }

        .btn-primary {
            background: linear-gradient(135deg, #22c55e, #16a34a);
            color: white;
            box-shadow: 0 10px 24px rgba(22, 163, 74, 0.6);
        }

        .btn-primary:hover {
            transform: translateY(-1px);
            box-shadow: 0 14px 30px rgba(22, 163, 74, 0.7);
        }

        .btn-ghost {
            background: transparent;
            color: #e5e7eb;
            border-color: rgba(148, 163, 184, 0.7);
        }

        .btn-ghost:hover {
            background: rgba(30, 64, 175, 0.5);
            border-color: #60a5fa;
        }

        .hint {
            font-size: 11px;
            color: #9ca3af;
            margin-top: 4px;
        }

        @media (max-width: 480px) {
            .card {
                margin: 12px;
                padding: 22px 18px 18px;
            }
        }
    </style>
</head>
<body>
<div class="card">
    <h2>Add New Book</h2>
    <p class="subtitle">Fill in the details below to register a book in the library database.</p>

    <form action="saveAndShowBooks.jsp" method="post">
        <div class="form-row">
            <label for="title">Title</label>
            <input type="text" id="title" name="title" placeholder="e.g. Operating System Concepts" required>
        </div>

        <div class="form-row">
            <label for="author">Author</label>
            <input type="text" id="author" name="author" placeholder="e.g. Silberschatz" required>
        </div>

        <div class="form-row">
            <label for="category">Category</label>
            <input type="text" id="category" name="category" placeholder="e.g. Computer Science" required>
        </div>

        <div class="form-row">
            <label for="available">Available Copies</label>
            <input type="number" id="available" name="available" min="0" placeholder="e.g. 5" required>
            <p class="hint">This represents how many copies of the book are currently available in the library.</p>
        </div>

        <div class="actions">
            <a href="index.jsp" class="btn btn-ghost">← Back to Home</a>
            <button type="submit" class="btn btn-primary">
                ➕ Save Book
            </button>
        </div>
    </form>
</div>
</body>
</html>
