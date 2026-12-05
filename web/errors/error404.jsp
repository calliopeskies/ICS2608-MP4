
<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>404 - Page Not Found</title>
    </head>
    <body>
        <header class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </header>

        <main class="main error-page">
            <h1>404</h1>
            <h2>Page Not Found</h2>
            <p>The page you are looking for does not exist.</p>
            <p>Please check the URL and try again.</p>
            <a class="error-btn" href="<%= request.getContextPath() %>/TaskManagerServlet">
                Return to Task Manager
            </a>
        </main>

        <footer class="headnfoot">
            <%= application.getAttribute("footerStuff") %>
        </footer>
    </body>
</html>
