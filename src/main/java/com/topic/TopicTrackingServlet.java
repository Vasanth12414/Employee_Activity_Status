package com.topic;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class TopicTrackingServlet
 */
@WebServlet("/TopicTrackingServlet")
public class TopicTrackingServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	 private static final String URL =
	            "jdbc:mysql://localhost:3306/training_db";

	    private static final String USER =
	            "root";

	    private static final String PASSWORD =
	            "Vasanth@15591";
	    
	    protected void doPost(
	            HttpServletRequest request,
	            HttpServletResponse response)
	            throws ServletException, IOException {


	        // ============================
	        // GET DATA FROM JSP
	        // ============================

	        String empId =
	                request.getParameter("empId");

	        String name =
	                request.getParameter("name");

	        String email =
	                request.getParameter("email");

	        String topicReadiness =
	                request.getParameter("topicReadiness");

	        String reachingStatus =
	                request.getParameter("reachingStatus");

	        String attendance =
	                request.getParameter("attendance");

	        String idVerification =
	                request.getParameter("idVerification");

	        String feedback =
	                request.getParameter("feedback");
	        String handsOnVerification =
	                request.getParameter("handsOnVerification");

	        String topicTrackerMorning =
	                request.getParameter("topicTrackerMorning");

	        String topicTrackerAfternoon =
	                request.getParameter("topicTrackerAfternoon");

	        String nextDayAcknowledgement =
	                request.getParameter("nextDayAcknowledgement");

	        String nextDayReadiness =
	                request.getParameter("nextDayReadiness");
	        String sql =
	                "INSERT INTO topic_tracking "
	                + "(emp_id, "
	                + "name, "
	                + "email, "
	                + "topic_readiness, "
	                + "reaching_status, "
	                + "attendance, "
	                + "id_collection_verification, "
	                + "feedback, "
	                + "hands_on_verification, "
	                + "topic_tracker_morning, "
	                + "topic_tracker_afternoon, "
	                + "next_day_topic_acknowledgement, "
	                + "next_day_topic_readiness) "
	                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
	        try {

	            // Load MySQL JDBC Driver

	            Class.forName(
	                    "com.mysql.cj.jdbc.Driver"
	            );


	            // Create Connection

	            Connection con =
	                    DriverManager.getConnection(
	                            URL,
	                            USER,
	                            PASSWORD
	                    );


	            // Prepare SQL Statement

	            PreparedStatement ps =
	                    con.prepareStatement(sql);


	            // ============================
	            // SET VALUES
	            // ============================

	            ps.setString(1, empId);

	            ps.setString(2, name);

	            ps.setString(3, email);
	            ps.setString(4, topicReadiness);

	            ps.setString(5, reachingStatus);

	            ps.setString(6, attendance);

	            ps.setString(7, idVerification);

	            ps.setString(8, feedback);

	            ps.setString(9, handsOnVerification);

	            ps.setString(10, topicTrackerMorning);

	            ps.setString(11, topicTrackerAfternoon);

	            ps.setString(12, nextDayAcknowledgement);

	            ps.setString(13, nextDayReadiness);


	            // ============================
	            // EXECUTE INSERT
	            // ============================

	            int result =
	                    ps.executeUpdate();
	            response.setContentType(
	                    "text/html;charset=UTF-8"
	            );


	            if (result > 0) {

	                response.getWriter().println(

	                    "<html>"
	                    + "<head>"
	                    + "<title>Success</title>"
	                    + "</head>"

	                    + "<body "
	                    + "style='font-family:Arial;"
	                    + "text-align:center;"
	                    + "padding-top:100px;'>"

	                    + "<h1 "
	                    + "style='color:green;'>"
	                    + "Details Submitted Successfully!"
	                    + "</h1>"

	                    + "<p>"
	                    + "Employee tracking details "
	                    + "have been saved."
	                    + "</p>"

	                    + "<br>"
	                    + "<a href='topicForm.jsp'>"
	                    + "Go Back To Form"
	                    + "</a>"

	                    + "</body>"
	                    + "</html>"
	                );
	            }


	            // ============================
	            // CLOSE RESOURCES
	            // ============================

	            ps.close();

	            con.close();


	        }
	        catch (Exception e) {

	            e.printStackTrace();


	            response.setContentType(
	                    "text/html;charset=UTF-8"
	            );


	            response.getWriter().println(

	                "<html>"
	                + "<head>"
	                + "<title>Error</title>"
	                + "</head>"

	                + "<body "
	                + "style='font-family:Arial;"
	                + "text-align:center;"
	                + "padding-top:100px;'>"

	                + "<h1 "
	                + "style='color:red;'>"
	                + "Error Occurred"
	                + "</h1>"

	                + "<p>"
	                + e.getMessage()
	                + "</p>"

	                + "<br>"
	                + "<a href='topicForm.jsp'>"
	                + "Go Back To Form"
	                + "</a>"

	                + "</body>"
	                + "</html>"
	            );
	        }
	    }


}
