<%@ page import="project.ConnectionProvider"%>
<%@ page import="java.sql.*"%>
<%@include file="adminHeader.jsp" %>
<%@include file="../footer.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <link rel="stylesheet" href="../css/ordersReceived-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">
    <title>Home</title>
    <style>
        .th-style { width: 25%; }
    </style>
</head>
<body>
    <div style="color: white; text-align: center; font-size: 30px;">Orders Received <i class="fas fa-archive"></i></div>
    <%
    String msg = request.getParameter("msg");
    if ("cancel".equals(msg)) {
    %>
        <h3 class="alert">Order Cancel Successfully!</h3>
    <% } %>
    <%
    if ("delivered".equals(msg)) {
    %>
        <h3 class="alert">Successfully Updated!</h3>
    <% } %>
    <%
    if ("invalid".equals(msg)) {
    %>
        <h3 class="alert">Some thing went wrong! Try Again!</h3>
    <% } %>

    <table id="customers">
        <tr>
            <th>Mobile Number</th>
            <th scope="col">Product Name</th>
            <th scope="col">Quantity</th>
            <th scope="col"><i class="fa fa-inr"></i> Sub Total</th>
            <th>Address</th>
            <th>City</th>
            <th>State</th>
            <th>Country</th>
            <th scope="col">Order Date</th>
            <th scope="col">Expected Delivery Date</th>
            <th scope="col">Payment Method</th>
            <th scope="col">T-ID</th>
            <th scope="col">Status</th>
            <th scope="col">Cancel order <i class='fas fa-window-close'></i></th>
            <th scope="col">Order Delivered <i class='fas fa-dolly'></i></th>
        </tr>
        <%
        try {
            Connection con = ConnectionProvider.getCon();
            Statement st = con.createStatement();
            // Corrected SQL query to include product name
            ResultSet rs = st.executeQuery("SELECT cart.*, product.name AS product_name FROM cart INNER JOIN product ON cart.product_id = product.id WHERE cart.status = 'processing'");
            while (rs.next()) {
        %>
            <tr>
                <td><%= rs.getString("mobileNumber") %></td>
                <td><%= rs.getString("product_name") %></td>
                <td><%= rs.getString("quantity") %></td>
                <td><i class="fa fa-inr"></i> <%= rs.getString("total") %></td>
                <td><%= rs.getString("address") %></td>
                <td><%= rs.getString("city") %></td>
                <td><%= rs.getString("state") %></td>
                <td><%= rs.getString("country") %></td>
                <td><%= rs.getString("orderDate") %></td>
                <td><%= rs.getString("delieveryDate") %></td>
                <td><%= rs.getString("payementMethod") %></td>
                <td><%= rs.getString("transactionId") %></td>
                <td><%= rs.getString("status") %></td>
                <td><a href="cancelOrdersAction.jsp?id=<%=rs.getString(2)%>&email=<%=rs.getString(1)%>">Cancel <i class='fas fa-window-close'></i></a></td>
                <td><a href="deliveredOrdersAction.jsp?id=<%=rs.getString(2)%>&email=<%=rs.getString(1)%>">Delivered <i class='fas fa-dolly'></i></a></td>
            </tr>
        <%
            }
        } catch (Exception e) {
            // Log the exception for debugging
            System.out.println("Error: " + e);
        }
        %>
    </table>
    <br>
    <br>
    <br>
</body>
</html>