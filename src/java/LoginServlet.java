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
import javax.servlet.RequestDispatcher;
import javax.servlet.http.HttpSession;

/**
 *
 * @author Angel
 */
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String inputUser = request.getParameter("username");
        String inputPass = request.getParameter("password");

        String adminUser = getServletConfig().getInitParameter("username1");
        String userUser = getServletConfig().getInitParameter("username2");
        String realPass = getServletConfig().getInitParameter("password");

        String errorMsg = null;
        boolean isUserValid = inputUser.equals(adminUser) || inputUser.equals(userUser);

        synchronized (getServletContext()) {
            java.util.List<?> members = (java.util.List<?>) getServletContext().getAttribute("taskMembers");

            if (members != null && members.contains(inputUser)) {
                isUserValid = true;
            }
        }

        if (inputUser.isEmpty() && inputPass.isEmpty()) {
            errorMsg = "Username and password cannot be empty.";
        } else if (inputUser.isEmpty() && inputPass.equals(realPass)) {
            errorMsg = "Username cannot be empty.";
        } else if (inputPass.isEmpty() && isUserValid) {
            errorMsg = "Password cannot be empty.";
        } else if (!isUserValid && inputPass.equals(realPass)) {
            errorMsg = "Username is incorrect.";
        } else if (!inputPass.equals(realPass) && isUserValid) {
            errorMsg = "Password is incorrect.";
        } else if (inputUser.isEmpty() && !inputPass.equals(realPass)) {
            errorMsg = "Username cannot be empty, and password is incorrect.";
        } else if (inputPass.isEmpty() && !isUserValid) {
            errorMsg = "Password cannot be empty, and username is incorrect.";
        } else if (!isUserValid && !inputPass.equals(realPass)) {
            errorMsg = "Username and password are incorrect.";
        }

        if (errorMsg != null) {
            request.setAttribute("msg", errorMsg);
            RequestDispatcher rd = request.getRequestDispatcher("error.jsp");
            rd.forward(request, response);
            return;
        } else if (isUserValid) {
            HttpSession oldSession = request.getSession(false);

            if (oldSession != null) {
                oldSession.invalidate();
            }

            HttpSession session = request.getSession(true);

            session.setAttribute("username", inputUser);

            if (inputUser.equals(adminUser)) {
                session.setAttribute("role", "admin");
            } else {
                session.setAttribute("role", "user");
            }

            response.sendRedirect(request.getContextPath()
                    + "/TaskManagerServlet");
            return;
        }

    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
