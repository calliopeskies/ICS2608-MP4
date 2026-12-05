
<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>500 - Internal Server Error</title>
    </head>
    <body>
        <header class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </header>

        <main class="main error-page">
            <h1>500</h1>
            <h2>Internal Server Error</h2>
            <p>An unexpected server error occurred.</p>
            <p>Please try again later.</p>
            <a class="error-btn" href="<%= request.getContextPath() %>/index.jsp">
                Return to Login
            </a>
        </main>

        <footer class="headnfoot">
            <%= application.getAttribute("footerStuff") %>
        </footer>
    </body>
</html>
