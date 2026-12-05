/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.HashMap;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Angel
 */
public class TaskManagerServlet extends HttpServlet {

    private final ArrayList<Map<String, String>> tasks = new ArrayList<>();
    private final ArrayList<String> members = new ArrayList<>();
    private int taskId = 1;

    @Override
    public void init() throws ServletException {
        members.add("user");

        tasks.add(createTask("Accomplish boilerplate", "user"));
        tasks.add(createTask("Upload on GitHub", "user"));
        tasks.add(createTask("Send GitHub repository to members", "user"));
        tasks.add(createTask("Submit Machine Problem #4", ""));

        getServletContext().setAttribute("taskList", tasks);
        getServletContext().setAttribute("taskMembers", members);
    }

    private Map<String, String> createTask(String title, String assignedUser) {
        Map<String, String> task = new HashMap<>();

        task.put("id", String.valueOf(taskId++));
        task.put("title", title);
        task.put("assignedUser", assignedUser);
        task.put("completed", "false");

        return task;
    }

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */

    protected void processRequest(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        response.setHeader("Cache-Control", "no-store");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("username") == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }

        String username = (String) session.getAttribute("username");
        String role = (String) session.getAttribute("role");

        boolean admin = "admin".equals(role);

        if (!admin && !"user".equals(role)) {
            response.sendError(403);
            return;
        }

        if ("POST".equals(request.getMethod())) {

            String action = request.getParameter("action");
            String inputTask = request.getParameter("task");
            String assignedUser = request.getParameter("assignedUser");
            String inputMember = request.getParameter("member");
            String id = request.getParameter("id");

            synchronized (getServletContext()) {

                if ("add".equals(action)) {

                    if (!admin) {
                        response.sendError(403);
                        return;
                    }

                    if (inputTask == null || inputTask.trim().isEmpty()
                            || inputTask.trim().length() > 120
                            || assignedUser == null
                            || (!assignedUser.isEmpty()
                            && !members.contains(assignedUser))) {
                        response.sendError(400);
                        return;
                    }

                    tasks.add(createTask(inputTask.trim(), assignedUser));
                } else if ("addMember".equals(action)) {

                    if (!admin) {
                        response.sendError(403);
                        return;
                    }

                    if (inputMember == null
                            || !inputMember.matches("[a-z0-9_]{1,24}")
                            || inputMember.equals("admin")
                            || members.contains(inputMember)) {
                        response.sendError(400);
                        return;
                    }

                    members.add(inputMember);
                } else if ("delete".equals(action)
                        || "assign".equals(action)
                        || "complete".equals(action)) {

                    if (("delete".equals(action)
                            || "assign".equals(action)) && !admin) {
                        response.sendError(403);
                        return;
                    }

                    Map<String, String> selectedTask = null;

                    for (Map<String, String> task : tasks) {
                        if (task.get("id").equals(id)) {
                            selectedTask = task;
                            break;
                        }
                    }

                    if (selectedTask == null) {
                        response.sendError(404);
                        return;
                    }

                    if ("delete".equals(action)) {
                        tasks.remove(selectedTask);
                    } else if ("assign".equals(action)) {

                        if (assignedUser == null
                                || (!assignedUser.isEmpty()
                                && !members.contains(assignedUser))) {
                            response.sendError(400);
                            return;
                        }

                        if (!assignedUser.equals(
                                selectedTask.get("assignedUser"))) {
                            selectedTask.put("completed", "false");
                        }

                        selectedTask.put("assignedUser", assignedUser);
                    } else if ("complete".equals(action)) {

                        if (admin || !username.equals(
                                selectedTask.get("assignedUser"))) {
                            response.sendError(403);
                            return;
                        }

                        boolean completed
                                = request.getParameter("completed") != null;

                        selectedTask.put("completed",
                                String.valueOf(completed));
                    }
                } else {
                    response.sendError(400);
                    return;
                }
            }

            response.sendRedirect(request.getContextPath()
                    + "/TaskManagerServlet");
            return;
        }

        ArrayList<Map<String, String>> taskList = new ArrayList<>();
        ArrayList<String> memberList;

        synchronized (getServletContext()) {

            for (Map<String, String> task : tasks) {
                if (admin || username.equals(task.get("assignedUser"))) {
                    taskList.add(new HashMap<>(task));
                }
            }

            memberList = new ArrayList<>(members);
        }

        request.setAttribute("tasks", taskList);
        request.setAttribute("members", memberList);
        request.setAttribute("username", username);

        if (admin) {
            request.getRequestDispatcher("adminPage.jsp")
                    .forward(request, response);
        } else {
            request.getRequestDispatcher("userPage.jsp")
                    .forward(request, response);
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
