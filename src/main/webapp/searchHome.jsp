<%@ page import="project.ConnectionProvider" %>
<%@ page import="java.sql.*" %>
<%@include file="header.jsp" %>
<%@include file="footer.jsp" %>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <title>Search Products</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            color: #333;
        }
        .search-container {
            text-align: center;
            margin: 20px 0;
        }
        .search-container input[type="text"] {
            width: 300px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .search-container input[type="submit"] {
            padding: 10px 20px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .search-container input[type="submit"]:hover {
            background-color: #218838;
        }
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid #ddd;
        }
        th, td {
            padding: 10px;
            text-align: center;
        }
        th {
            background-color: #28a745;
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f2f2f2;
        }
        tr:hover {
            background-color: #ddd;
        }
        .no-results {
            text-align: center;
            color: #dc3545;
            font-size: 20px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="search-container">
        <h2>Search Products</h2>
        <form action="searchHome.jsp" method="get">
            <input type="text" name="search" placeholder="Search by name or category..." required>
            <input type="submit" value="Search">
        </form>
    </div>

    <%
    int z = 0; // Flag to check if any results are found
    try {
        String search = request.getParameter("search");
        if (search != null && !search.trim().isEmpty()) {
            Connection con = ConnectionProvider.getCon();
            String sqlQuery = "SELECT * FROM product WHERE (name LIKE ? OR category LIKE ?) AND active='Yes'";
            PreparedStatement ps = con.prepareStatement(sqlQuery);
            ps.setString(1, "%" + search + "%");
            ps.setString(2, "%" + search + "%");
            ResultSet rs = ps.executeQuery();
    %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Category</th>
                        <th><i class="fa fa-inr"></i> Price</th>
                        <th>Add to Cart <i class='fas fa-cart-plus'></i></th>
                    </tr>
                </thead>
                <tbody>
    <%
            while (rs.next()) {
                z = 1; // Set flag to 1 if results are found
    %>
                <tr>
                    <td><%= rs.getString("id") %></td>
                    <td><%= rs.getString("name") %></td>
                    <td><%= rs.getString("category") %></td>
                    <td><i class="fa fa-inr"></i> <%= rs.getString("price") %></td>
                    <td><a href="addToCartAction.jsp?id=<%= rs.getString("id") %>">Add to Cart <i class='fas fa-cart-plus'></i></a></td>
                </tr>
    <%
            }
    %>
                </tbody>
            </table>
    <%
            if (z == 0) {
    %>
                <div class="no-results">No products found matching your search.</div>
    <%
            }
            rs.close();
            ps.close();
            con.close();
        } else {
    %>
            <div class="no-results">Please enter a search term.</div>
    <%
        }
    } catch (Exception e) {
        System.out.println("Exception: " + e);
    %>
        <div class="no-results">An error occurred while searching. Please try again later.</div>
    <%
    }
    %>
</body>
</html>