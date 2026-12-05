
<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>400 - Bad Request</title>
    </head>
    <body>
        <header class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </header>

        <main class="main error-page">
            <h1>400</h1>
            <h2>Bad Request</h2>
            <p>The request contains invalid or missing information.</p>
            <p>Please check your input and try again.</p>
            <a class="error-btn" href="<%= request.getContextPath() %>/TaskManagerServlet">
                Return to Task Manager
            </a>
        </main>

        <footer class="headnfoot">
            <%= application.getAttribute("footerStuff") %>
        </footer>
    </body>
</html>
