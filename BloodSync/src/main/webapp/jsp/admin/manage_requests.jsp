<%@page import="java.util.List"%>
<%@page import="Pojo.BloodRequestPojo"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
List<BloodRequestPojo> bloodRequests = (List<BloodRequestPojo>) request.getAttribute("bloodReqList");

String status = (String) request.getAttribute("status");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Manage Blood Requests</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/style.css">


</head>
<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);

if (session.getAttribute("isAdmin") == null) {
    response.sendRedirect(request.getContextPath() + "/jsp/admin/Admin_login.jsp");
    return;
}
%>
<body>

	<header>

		<h1>Manage Blood Requests</h1>

		<%@ include file="navbar.jsp"%>

	</header>

	<section class="content">

		<h2>All Blood Requests</h2>

		<%
		if ("success".equals(status)) {
		%>

		<p style="color: green;">Operation completed successfully.</p>

		<%
} else if ("failed".equals(status)) {
%>

		<p style="color: red;">Operation failed.</p>

		<%
}
%>

		<table>

			<thead>

				<tr>

					<th>Request ID</th>
					<th>Hospital</th>
					<th>Blood Type</th>
					<th>Requested Units</th>
					<th>Urgency</th>
					<th>Status</th>
					<th>Request Date</th>
					<th>Actions</th>

				</tr>

			</thead>

			<tbody>

				<%
				if (bloodRequests != null && !bloodRequests.isEmpty()) {

					for (BloodRequestPojo requestPojo : bloodRequests) {
				%>

				<tr>

					<td><%=requestPojo.getRequestId()%></td>

					<td><%=requestPojo.getHospitalName()%></td>

					<td><%=requestPojo.getBloodType()%></td>

					<td><%=requestPojo.getRequestedUnits()%></td>

					<td><%=requestPojo.getUrgency()%></td>

					<td><%=requestPojo.getStatus()%></td>

					<td><%=requestPojo.getRequestDate()%></td>

					<td>
						<%
						if ("Pending".equalsIgnoreCase(requestPojo.getStatus())) {
						%>

						<form action="<%=request.getContextPath()%>/ManageBloodRequest"
							method="post" style="display: inline;">

							<input type="hidden" name="id"
								value="<%=requestPojo.getRequestId()%>"> <input
								type="hidden" name="status" value="Approved">

							<button type="submit">Approve</button>

						</form>

						<form action="<%=request.getContextPath()%>/ManageBloodRequest"
							method="post" style="display: inline;">

							<input type="hidden" name="id"
								value="<%=requestPojo.getRequestId()%>"> <input
								type="hidden" name="status" value="Rejected">

							<button type="submit">Reject</button>

						</form> <%
} else {
%> <strong> <%=requestPojo.getStatus()%>

					</strong> <%
}
%>

					</td>

				</tr>

				<%
				}
				} else {
				%>

				<tr>

					<td colspan="8" style="text-align: center;">No blood requests
						found.</td>

				</tr>

				<%
}
%>

			</tbody>

		</table>

	</section>

</body>

</html>