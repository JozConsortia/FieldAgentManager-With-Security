package za.ac.tut.web;

import za.ac.tut.model.bl.FiledAgentFacadeLocal;
import za.ac.tut.model.entity.FiledAgent;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

public class ManagerServlet extends HttpServlet {

    @EJB
    private FiledAgentFacadeLocal agentFacade;

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("managerDashboard.jsp");
            return;
        }

        switch (action) {
            case "showAll":
                List<FiledAgent> allAgents = agentFacade.findAll();
                request.setAttribute("agents", allAgents);
                request.setAttribute("title", "All Field Agents");
                request.setAttribute("count", allAgents.size());
                break;
            case "filterGender":
                char gender = request.getParameter("gender").charAt(0);
                List<FiledAgent> byGender = agentFacade.findByGender(gender);
                request.setAttribute("agents", byGender);
                request.setAttribute("title", "Agents of Gender: " + gender);
                request.setAttribute("count", byGender.size());
                break;
            case "marriedByGender":
                char marriedGender = request.getParameter("marriedGender").charAt(0);
                List<FiledAgent> married = agentFacade.findMarriedByGender(marriedGender);
                request.setAttribute("agents", married);
                request.setAttribute("title", "Married Agents (Gender: " + marriedGender + ")");
                request.setAttribute("count", married.size());
                break;
            case "ageRange":
                int minAge = Integer.parseInt(request.getParameter("minAge"));
                int maxAge = Integer.parseInt(request.getParameter("maxAge"));
                char ageGender = request.getParameter("ageGender").charAt(0);
                List<FiledAgent> ageRangeList = agentFacade.findByAgeRangeAndGender(minAge, maxAge, ageGender);
                request.setAttribute("agents", ageRangeList);
                request.setAttribute("title", "Agents Age " + minAge + " - " + maxAge + " (Gender: " + ageGender + ")");
                request.setAttribute("count", ageRangeList.size());
                break;
            case "oldest":
                FiledAgent oldest = agentFacade.findOldestAgent();
                request.setAttribute("oldestAgent", oldest);
                request.getRequestDispatcher("/displayOldest.jsp").forward(request, response);
                return;
            default:
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Unknown action");
                return;
        }
        request.getRequestDispatcher("/displayAgents.jsp").forward(request, response);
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