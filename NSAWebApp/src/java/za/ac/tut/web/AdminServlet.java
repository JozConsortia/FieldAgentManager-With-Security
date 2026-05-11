package za.ac.tut.web;

import za.ac.tut.model.bl.FiledAgentFacadeLocal;
import za.ac.tut.model.entity.FiledAgent;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Calendar;

public class AdminServlet extends HttpServlet {

    @EJB
    private FiledAgentFacadeLocal agentFacade;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if ("POST".equals(request.getMethod())) {
            // Process registration
            try {
                String id = request.getParameter("id");
                String name = request.getParameter("name");
                String genderStr = request.getParameter("gender");
                char gender = (genderStr != null && !genderStr.isEmpty()) ? genderStr.charAt(0) : ' ';
                String dobStr = request.getParameter("dob");
                String maritalStatus = request.getParameter("maritalStatus");

                if (id == null || name == null || dobStr == null || maritalStatus == null || gender == ' ') {
                    request.setAttribute("error", "All fields are required.");
                    request.getRequestDispatcher("/register.jsp").forward(request, response);
                    return;
                }

                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                Date dob = sdf.parse(dobStr);
                int age = calculateAge(dob);

                FiledAgent agent = new FiledAgent();
                agent.setId(id);
                agent.setName(name);
                agent.setAge(age);
                agent.setGender(gender);
                agent.setDob(dob);
                agent.setMaritalStatus(maritalStatus);
                agent.setCreationDate(new Date()); // timestamp

                agentFacade.create(agent);
                request.setAttribute("success", "Agent registered successfully!");
            } catch (Exception e) {
                request.setAttribute("error", "Registration failed: " + e.getMessage());
            }
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        } else {
            // GET request – show registration form
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }

    private int calculateAge(Date dob) {
        Calendar dobCal = Calendar.getInstance();
        dobCal.setTime(dob);
        Calendar today = Calendar.getInstance();
        int age = today.get(Calendar.YEAR) - dobCal.get(Calendar.YEAR);
        if (today.get(Calendar.DAY_OF_YEAR) < dobCal.get(Calendar.DAY_OF_YEAR)) {
            age--;
        }
        return age;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}