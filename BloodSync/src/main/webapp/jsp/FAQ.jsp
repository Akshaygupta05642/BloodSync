
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BloodSync - FAQ</title>

    <link rel="stylesheet"
          href="<%=request.getContextPath()%>/css/faq.css">

</head>

<body>

<header>
    <h1>BloodSync - Frequently Asked Questions</h1>
</header>

<main class="faq-page">

    <h1>Frequently Asked Questions</h1>

    <details class="faq-item">
        <summary>1. What is BloodSync?</summary>
        <p>BloodSync is a blood donor and blood request management system that connects donors and people who need blood.</p>
    </details>

    <details class="faq-item">
        <summary>2. How can I register as a donor?</summary>
        <p>Open the Find Donor registration page, enter your details and blood group, and click Register.</p>
    </details>

    <details class="faq-item">
        <summary>3. Which blood groups are supported?</summary>
        <p>A+, A-, B+, B-, AB+, AB-, O+ and O- blood groups are supported.</p>
    </details>

    <details class="faq-item">
        <summary>4. How can a hospital request blood?</summary>
        <p>Open the Request Blood page, enter hospital details, blood group, required units and urgency level, then submit the form.</p>
    </details>

    <details class="faq-item">
        <summary>5. What urgency levels are available?</summary>
        <p>High, Medium and Low urgency levels are available.</p>
    </details>

    <details class="faq-item">
        <summary>6. How does the admin manage records?</summary>
        <p>The admin can log in to manage donors, blood requests and blood stock.</p>
    </details>

    <details class="faq-item">
        <summary>7. Can users track their blood requests?</summary>
        <p>Currently, blood requests are managed through the admin dashboard. A separate public tracking page is not available.</p>
    </details>

    <details class="faq-item">
        <summary>8. What should I do in an emergency?</summary>
        <p>Contact a hospital or qualified medical professional immediately. BloodSync does not replace emergency medical services.</p>
    </details>

    <details class="faq-item">
        <summary>9. Who can help if I face a problem?</summary>
        <p>Contact the project administrator or your institution for assistance.</p>
    </details>

</main>

</body>
</html>
