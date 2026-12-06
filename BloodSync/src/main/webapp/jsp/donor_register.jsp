<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Registration page</title>

    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/style.css">
  
</head>

<body>

<header>
    <h1>Donor Registration</h1>
</header>

<section class="form-container">

    <form action="<%=request.getContextPath()%>/DonorServlet"
          method="post">

        <label for="fname">Full Name</label><br>

        <input type="text"
               id="fname"
               name="name"
               required>

        <label for="btype">Blood Type</label><br>

        <select name="blood_type"
                id="btype"
                required>

            <option value="">Select</option>
            <option value="A+">A+</option>
            <option value="A-">A-</option>
            <option value="AB+">AB+</option>
            <option value="AB-">AB-</option>
            <option value="B+">B+</option>
            <option value="B-">B-</option>
            <option value="O+">O+</option>
            <option value="O-">O-</option>

        </select>

        <br>

        <label for="cname">City</label><br>

        <input type="text"
               id="cname"
               name="city"
               required>

        <label for="number">Number</label><br>

        <input type="tel"
               id="number"
               name="contact"
               required>

        <label for="bloodUnits">Blood Units</label><br>

        <input type="number"
               id="bloodUnits"
               name="blood_units"
               min="1"
               required>

        <button type="submit">Register</button>

    </form>

</section>


<%
    String status = (String) request.getAttribute("status");
    String error = (String) request.getAttribute("error");

    if ("success".equals(status)) {
%>

<script>
    alert("Donor registered successfully!");
</script>

<%
    } else if ("failed".equals(status)) {
%>

<script>
    alert("Donor registration failed: <%= error %>");
</script>

<%
    }
%>


<%@ include file="/jsp/Footer.jsp" %>

</body>
</html>