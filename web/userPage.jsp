
<%@page contentType="text/html" pageEncoding="UTF-8" session="false"%>
<%@page import="java.util.List, java.util.Map"%>

<%!
    private String escapeHtml(String text) {
        if (text == null) {
            return "";
        }

        return text.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>

<%
    List<Map<String, String>> tasks =
            (List<Map<String, String>>) request.getAttribute("tasks");

    String username = (String) request.getAttribute("username");

    if (tasks == null || username == null) {
        response.sendRedirect(request.getContextPath()
                + "/TaskManagerServlet");
        return;
    }

    int completed = 0;

    for (Map<String, String> task : tasks) {
        if ("true".equals(task.get("completed"))) {
            completed++;
        }
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Page</title>
    </head>

    <body>
        <div class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </div>

        <div class="main user-dashboard">

            <h1>Task Manager</h1>
            <h2>Team Member</h2>

            <p>Welcome, <%= escapeHtml(username) %>!</p>

            <div class="task-list">

                <h3>My Tasks</h3>

                <% if (tasks.isEmpty()) { %>
                    <p>No tasks assigned to you.</p>
                <% } %>

                <% for (Map<String, String> task : tasks) { %>

                    <div class="task-card">

                        <form action="TaskManagerServlet" method="POST">

                            <input type="hidden" name="action" value="complete">

                            <input type="hidden" name="id"
                                   value="<%= task.get("id") %>">

                            <label>
                                <input type="checkbox" name="completed"
                                    <%= "true".equals(task.get("completed"))
                                            ? "checked" : "" %>>

                                <%= escapeHtml(task.get("title")) %>
                            </label>

                            <p>
                                Status:
                                <%= "true".equals(task.get("completed"))
                                        ? "Completed" : "Pending" %>
                            </p>

                            <button type="submit">Save</button>

                        </form>

                    </div>

                <% } %>

                <p class="progress-summary">
                    Completed <%= completed %> of <%= tasks.size() %>
                </p>

            </div>

        </div>

        <div class="headnfoot">
            <%= application.getAttribute("footerStuff") %>
        </div>

    </body>
</html>
