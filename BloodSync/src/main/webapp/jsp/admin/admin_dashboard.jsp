<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.Map"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
    content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

<link rel="stylesheet"
    href="<%=request.getContextPath()%>/css/style.css">


</head>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

if (session.getAttribute("isAdmin") == null) {
    response.sendRedirect(request.getContextPath() +"/jsp/admin/Admin_login.jsp");
    return;
}
%>
<body>

<header>

    <h1>Admin Dashboard</h1>

    <%@ include file="navbar.jsp"%>

</header>

<br>

<%
Map<String, Integer> stats =
    (Map<String, Integer>) request.getAttribute("stats");

int donorCount = 0;
int requestCount = 0;
int availableUnits = 0;

if (stats != null) {

    if (stats.get("donorCount") != null) {
        donorCount = stats.get("donorCount");
    }

    if (stats.get("requestCount") != null) {
        requestCount = stats.get("requestCount");
    }

    if (stats.get("availableUnits") != null) {
        availableUnits = stats.get("availableUnits");
    }
}
%>

<section class="dashboard">

    <div class="card">

        <h2>Total Donors</h2>

        <p id="donorCount">
            <%= donorCount %>
        </p>

    </div>


    <div class="card">

        <h2>Pending Blood Requests</h2>

        <p id="requestCount">
            <%= requestCount %>
        </p>

    </div>


    <div class="card">

        <h2>Blood Stock Available</h2>

        <p id="bloodStock">
            <%= availableUnits %>
        </p>

    </div>

</section>

<%@ include file="/jsp/Footer.jsp"%>

</body>

</html>