<%
String admin = (String) session.getAttribute("admin");

if(admin == null){
    response.sendRedirect("adminLogin.jsp");
    return;
}
%>

<%@ page import="java.sql.*" %>
<%@ page import="com.radiance.db.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registered Teams</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body{
            background:#111;
            color:white;
        }
        .table-container{
            margin:40px auto;
            width:90%;
        }
        h2{
            text-align:center;
            margin-bottom:30px;
        }
    </style>
</head>
<body>
<a href="LogoutServlet" 
style="
background:red;
color:white;
padding:10px 18px;
text-decoration:none;
border-radius:8px;
float:right;
margin-bottom:20px;
">
Logout
</a>

<div class="table-container">
    <h2>🎮 Registered Teams Dashboard</h2>

    <table class="table table-bordered table-dark table-hover">
        <thead>
            <tr>
                <th>Team ID</th>
                <th>Team Name</th>
                <th>Captain Name</th>
                <th>Captain Email</th>
                <th>Contact</th>
                <th>Game</th>
                <th>Player Name</th>
                <th>Player ID</th>
                <th>Role</th>
            </tr>
        </thead>
        <tbody>

        <%
            try {
                Connection con = DBConnection.getConnection();

                String sql = "SELECT t.team_id, t.team_name, t.captain_name, t.captain_email, t.captain_contact, t.game_title, p.player_name, p.player_game_id, p.player_role FROM teams t JOIN team_members p ON t.team_id = p.team_id";

                PreparedStatement pst = con.prepareStatement(sql);
                ResultSet rs = pst.executeQuery();

                while(rs.next()) {
        %>

            <tr>
                <td><%= rs.getInt("team_id") %></td>
                <td><%= rs.getString("team_name") %></td>
                <td><%= rs.getString("captain_name") %></td>
                <td><%= rs.getString("captain_email") %></td>
                <td><%= rs.getString("captain_contact") %></td>
                <td><%= rs.getString("game_title") %></td>
                <td><%= rs.getString("player_name") %></td>
                <td><%= rs.getString("player_game_id") %></td>
                <td><%= rs.getString("player_role") %></td>
            </tr>

        <%
                }
                con.close();
            } catch(Exception e){
                out.println("<tr><td colspan='9'>Error: " + e.getMessage() + "</td></tr>");
            }
        %>

        </tbody>
    </table>
</div>

</body>
</html>