
<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>403 - Forbidden</title>
    </head>
    <body>
        <header class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </header>

        <main class="main error-page">
            <h1>403</h1>
            <h2>Forbidden</h2>
            <p>You do not have permission to access this resource.</p>
            <p>Please use an account with the appropriate permissions.</p>
            <a class="error-btn" href="<%= request.getContextPath() %>/TaskManagerServlet">
                Return to Task Manager
            </a>
        </main>

        <footer class="headnfoot">
            <%= application.getAttribute("footerStuff") %>
        </footer>
    </body>
</html>
