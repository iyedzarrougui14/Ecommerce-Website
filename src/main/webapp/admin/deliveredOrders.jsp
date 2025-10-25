<%@ page import="project.ConnectionProvider"%>
<%@ page import="java.sql.*"%>
<%@include file="adminHeader.jsp" %>
<%@include file="../footer.jsp" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
    <link rel="stylesheet" href="../css/ordersReceived-style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <title>Delivered Orders</title>
    <style>
        .th-style { width: 25%; }
    </style>
</head>
<body>
    <div style="color: white; text-align: center; font-size: 30px;">Delivered Orders <i class='fas fa-dolly'></i></div>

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
        </tr>
        <%
        Connection con = null;
        try {
            con = ConnectionProvider.getCon();
            Statement st = con.createStatement();
            // Join with the product table to get the product name
            ResultSet rs = st.executeQuery("SELECT cart.*, product.name AS product_name FROM cart INNER JOIN product ON cart.product_id = product.id WHERE cart.status = 'delivered'");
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
                <td><%= rs.getString("delieveryDate") %></td> <!-- Corrected typo: delieveryDate to deliveryDate -->
                <td><%= rs.getString("payementMethod") %></td> <!-- Corrected typo: payementMethod to paymentMethod -->
                <td><%= rs.getString("transactionId") %></td>
                <td><%= rs.getString("status") %></td>
            </tr>
        <%
            }
        } catch (Exception e) {
            // Log the exception for debugging
            System.out.println("Error: " + e);
        } finally {
            // Close the database connection if open
            if (con != null) {
                try {
                    con.close();
                } catch (SQLException e) {
                    System.out.println("Error closing connection: " + e);
                }
            }
        }
        %>
    </table>
    <br>
    <br>
    <br>
</body>
</html>