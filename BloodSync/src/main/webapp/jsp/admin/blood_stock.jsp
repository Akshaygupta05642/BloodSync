<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="Pojo.BloodStockPojo" %>

<%
    List<BloodStockPojo> bloodStockList =
            (List<BloodStockPojo>) request.getAttribute("bloodStockList");

    String status = (String) request.getAttribute("status");
%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Blood Stock</title>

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

        <h1>Blood Stock</h1>

        <%@ include file="navbar.jsp" %>

    </header>

    <section class="content">

        <h2>Available Blood Stock</h2>

        <% if ("failed".equals(status)) { %>

            <p style="color: red;">
                Unable to load blood stock.
            </p>

        <% } %>

        <table>

            <thead>

                <tr>
                    <th>Blood Type</th>
                    <th>Available Units</th>
                    <th>Donated Units</th>
                    <th>Total Units</th>
                </tr>

            </thead>

            <tbody>

                <% if (bloodStockList != null && !bloodStockList.isEmpty()) { %>

                    <% for (BloodStockPojo stock : bloodStockList) { %>

                        <tr>

                            <td>
                                <%= stock.getBloodType() %>
                            </td>

                            <td>
                                <%= stock.getAvailableUnits() %>
                            </td>

                            <td>
                                <%= stock.getDonatedUnits() %>
                            </td>

                            <td>
                                <%= stock.getTotalUnits() %>
                            </td>

                        </tr>

                    <% } %>

                <% } else { %>

                    <tr>

                        <td colspan="4" style="text-align: center;">
                            No blood stock available.
                        </td>

                    </tr>

                <% } %>

            </tbody>

        </table>

    </section>

</body>

</html>