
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

    List<String> members =
            (List<String>) request.getAttribute("members");

    if (tasks == null || members == null) {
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
        <title>Admin Page</title>
    </head>

    <body>
        <div class="headnfoot">
            <%= application.getAttribute("headerStuff") %>
        </div>

        <div class="main admin-dashboard">

            <h1>Task Manager</h1>
            <h2>Team Leader</h2>

            <div class="member-section">

                <h3>Workspace Members</h3>

                <ul>
                    <% for (String member : members) { %>
                        <li><%= escapeHtml(member) %></li>
                    <% } %>
                </ul>

                <form action="TaskManagerServlet" method="POST">
                    <input type="hidden" name="action" value="addMember">

                    <label for="member">Username:</label>
                    <input type="text" id="member" name="member"
                           pattern="[a-z0-9_]{1,24}" required>

                    <button type="submit">Add Member</button>
                </form>

            </div>

            <div class="create-task">

                <h3>Add Task</h3>

                <form action="${pageContext.request.contextPath}/TaskManagerServlet"
                      method="POST">

                    <input type="hidden" name="action" value="add">

                    <label for="task">Task:</label>
                    <input type="text" id="task" name="task"
                           maxlength="120" required>

                    <label for="assignedUser">Assign to:</label>

                    <select id="assignedUser" name="assignedUser">
                        <option value="">Unassigned</option>

                        <% for (String member : members) { %>
                            <option value="<%= escapeHtml(member) %>">
                                <%= escapeHtml(member) %>
                            </option>
                        <% } %>
                    </select>

                    <button type="submit">Add Task</button>
                </form>

            </div>

            <div class="task-list">

                <h3>All Tasks</h3>

                <% if (tasks.isEmpty()) { %>
                    <p>No tasks available.</p>
                <% } %>

                <% for (Map<String, String> task : tasks) { %>

                    <div class="task-card">

                        <p>
                            <strong><%= escapeHtml(task.get("title")) %></strong>
                        </p>

                        <p>
                            Status:
                            <%= "true".equals(task.get("completed"))
                                    ? "Completed" : "Pending" %>
                        </p>

                        <form action="TaskManagerServlet" method="POST">

                            <input type="hidden" name="action" value="assign">
                            <input type="hidden" name="id"
                                   value="<%= task.get("id") %>">

                            <label>Assigned to:</label>

                            <select name="assignedUser" aria-label="Assigned member">
                                <option value="">Unassigned</option>

                                <% for (String member : members) { %>
                                    <option value="<%= escapeHtml(member) %>"
                                        <%= member.equals(task.get("assignedUser"))
                                                ? "selected" : "" %>>
                                        <%= escapeHtml(member) %>
                                    </option>
                                <% } %>
                            </select>

                            <button type="submit">Assign</button>
                        </form>

                        <form action="TaskManagerServlet" method="POST">

                            <input type="hidden" name="action" value="delete">

                            <input type="hidden" name="id"
                                   value="<%= task.get("id") %>">

                            <button type="submit">Delete</button>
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
