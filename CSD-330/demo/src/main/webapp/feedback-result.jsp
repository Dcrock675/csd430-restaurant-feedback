<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>

<!--
  File: feedback-result.jsp
  Purpose: Receives the POST data from feedback-form.html and displays it
  back to the user in an HTML table.

  How this page is built:
    - All Java code lives inside scriptlet tags <% %>.
    - All HTML tags are written as plain HTML, not printed out from inside
      a scriptlet with something like out.println("<tr>"). The only place
      a scriptlet is opened in the middle of the HTML is to control a loop
      (the checkbox list below), and even there the <li> tag itself is
      written as plain HTML between the loop's opening and closing braces.
    - The data is pulled from the request object with request.getParameter()
      for single-value fields and request.getParameterValues() for the
      checkbox group, since more than one checkbox can be checked.
-->

<%
    // ----- Pull the simple, single-value fields off the request -----
    String custName      = request.getParameter("custName");
    String custEmail     = request.getParameter("custEmail");
    String visitDate     = request.getParameter("visitDate");
    String mealOrdered   = request.getParameter("mealOrdered");
    String overallRating = request.getParameter("overallRating");
    String serviceSpeed  = request.getParameter("serviceSpeed");
    String recommend     = request.getParameter("recommend");
    String comments      = request.getParameter("comments");

    // Checkboxes with the same name come back as an array, not a single String
    String[] enjoyed = request.getParameterValues("enjoyed");

    // ----- Fill in safe defaults so the page never prints "null" -----
    if (custName == null || custName.trim().equals(""))      { custName = "Not provided"; }
    if (custEmail == null || custEmail.trim().equals(""))    { custEmail = "Not provided"; }
    if (visitDate == null || visitDate.trim().equals(""))    { visitDate = "Not provided"; }
    if (mealOrdered == null || mealOrdered.trim().equals("")){ mealOrdered = "Not provided"; }
    if (overallRating == null)                                { overallRating = "Not provided"; }
    if (serviceSpeed == null)                                 { serviceSpeed = "Not provided"; }
    if (recommend == null)                                    { recommend = "Not provided"; }
    if (comments == null || comments.trim().equals(""))      { comments = "No comments left"; }
    if (enjoyed == null)                                      { enjoyed = new String[]{"Nothing selected"}; }

    // ----- A small bit of real logic, not just echoing the form back -----
    // Turn the rating word into points, then add a point if they would recommend us.
    // This gives a quick 1-5 satisfaction score calculated on the server side.
    int ratingPoints = 0;
    if (overallRating.equals("Excellent"))     { ratingPoints = 4; }
    else if (overallRating.equals("Good"))     { ratingPoints = 3; }
    else if (overallRating.equals("Average"))  { ratingPoints = 2; }
    else if (overallRating.equals("Poor"))     { ratingPoints = 1; }

    int recommendBonus = recommend.equals("Yes") ? 1 : 0;
    int satisfactionScore = ratingPoints + recommendBonus;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Feedback Summary</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    margin: 0;
    padding: 20px;
  }
  .container {
    max-width: 700px;
    margin: 0 auto;
    background-color: #ffffff;
    padding: 25px 30px;
    border-radius: 8px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.15);
  }
  h1 {
    color: #8b1e1e;
    text-align: center;
  }
  p.summary {
    color: #444;
    line-height: 1.5;
  }
  table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
  }
  th, td {
    border: 1px solid #ccc;
    padding: 10px;
    text-align: left;
    vertical-align: top;
  }
  th {
    background-color: #8b1e1e;
    color: white;
  }
  tr:nth-child(even) {
    background-color: #f9f1f1;
  }
  ul {
    margin: 0;
    padding-left: 18px;
  }
</style>
</head>
<body>

<div class="container">

  <h1>Customer Feedback Summary</h1>

  <!-- Overall data description, required by the assignment -->
  <p class="summary">
    This page shows the feedback <%= custName %> submitted about their visit on
    <%= visitDate %>. Every field below was collected from the feedback form and
    is shown here along with a short description of what that field is for.
  </p>

  <table>
    <tr>
      <th>Field</th>
      <th>Description</th>
      <th>Value Submitted</th>
    </tr>
    <tr>
      <td>Customer Name</td>
      <td>Name of the person leaving the feedback</td>
      <td><%= custName %></td>
    </tr>
    <tr>
      <td>Email Address</td>
      <td>Contact email in case the restaurant wants to follow up</td>
      <td><%= custEmail %></td>
    </tr>
    <tr>
      <td>Date of Visit</td>
      <td>The day the customer came in to eat</td>
      <td><%= visitDate %></td>
    </tr>
    <tr>
      <td>Meal Ordered</td>
      <td>The dish or meal the customer had</td>
      <td><%= mealOrdered %></td>
    </tr>
    <tr>
      <td>Overall Rating</td>
      <td>How the customer rated the visit as a whole</td>
      <td><%= overallRating %></td>
    </tr>
    <tr>
      <td>Service Speed</td>
      <td>How fast the customer felt the service was</td>
      <td><%= serviceSpeed %></td>
    </tr>
    <tr>
      <td>What They Enjoyed</td>
      <td>Parts of the visit the customer marked as a positive (checkbox group)</td>
      <td>
        <ul>
<%
    // Loop is the only Java logic here. The <li> tag itself stays
    // out in the regular HTML, not built inside the scriptlet.
    for (int i = 0; i < enjoyed.length; i++) {
%>
          <li><%= enjoyed[i] %></li>
<%
    }
%>
        </ul>
      </td>
    </tr>
    <tr>
      <td>Would Recommend</td>
      <td>Whether the customer would tell a friend to eat here</td>
      <td><%= recommend %></td>
    </tr>
    <tr>
      <td>Additional Comments</td>
      <td>Anything else the customer wanted to add</td>
      <td><%= comments %></td>
    </tr>
    <tr>
      <td>Satisfaction Score</td>
      <td>Calculated from the rating plus a point if they would recommend us</td>
      <td><%= satisfactionScore %> out of 5</td>
    </tr>
  </table>

</div>

</body>
</html>
