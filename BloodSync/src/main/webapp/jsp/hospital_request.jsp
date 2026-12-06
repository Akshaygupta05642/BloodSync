<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <title>Hospital Request Registration</title>

    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/style.css">
         
</head>

<body>

<header>
    <h1>Hospital Request Registration</h1>
</header>

<section class="form-container">

    <form action="<%=request.getContextPath()%>/HospitalRequestServlet"
          method="post">

        <label for="fname">Hospital Name:</label><br/>
        <input type="text"
               id="fname"
               name="hospital_name"
               required>

        <br/>

        <label for="btype">Required Blood Type:</label><br/>

        <select name="blood_type" id="btype" required>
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

        <br/>

        <label for="bUnits">Blood Units:</label><br/>

        <input type="number"
               id="bUnits"
               name="requested_units"
               min="1"
               required>

        <br/>

        <label for="uLevel">Urgency Level:</label><br/>

        <select name="urgency" id="uLevel" required>
            <option value="">Select</option>
            <option value="High">High</option>
            <option value="Medium">Medium</option>
            <option value="Low">Low</option>
        </select>

        <br/>

        <button type="submit">Submit Request</button>

    </form>

</section>

<%@ include file="/jsp/Footer.jsp"%>

<script src="<%=request.getContextPath()%>/js/Hospital_Validate.js"></script>


</body>
</html>