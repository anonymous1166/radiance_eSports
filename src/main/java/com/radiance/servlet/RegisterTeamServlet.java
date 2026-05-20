package com.radiance.servlet;

import com.radiance.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@SuppressWarnings("serial")
@WebServlet("/RegisterTeamServlet")
public class RegisterTeamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        Connection con = null;
        PreparedStatement pst = null;
        PreparedStatement playerPst = null;
        ResultSet rs = null;

        try {
            // Get form data
            String teamName = request.getParameter("teamName");
            String captainName = request.getParameter("captainName");
            String captainEmail = request.getParameter("captainEmail");
            String captainContact = request.getParameter("captainContact");
            String gameTitle = request.getParameter("gameTitle");

            int teamSize = Integer.parseInt(request.getParameter("teamSize"));

            // DB connection
            con = DBConnection.getConnection();

            // STEP 1: Save team details
            String teamSql = "INSERT INTO teams(team_name, captain_name, captain_email, captain_contact, game_title, team_size) VALUES (?, ?, ?, ?, ?, ?)";

            pst = con.prepareStatement(teamSql, Statement.RETURN_GENERATED_KEYS);

            pst.setString(1, teamName);
            pst.setString(2, captainName);
            pst.setString(3, captainEmail);
            pst.setString(4, captainContact);
            pst.setString(5, gameTitle);
            pst.setInt(6, teamSize);

            int teamResult = pst.executeUpdate();

            int teamId = 0;

            // STEP 2: Get inserted team ID
            if (teamResult > 0) {
                rs = pst.getGeneratedKeys();

                if (rs.next()) {
                    teamId = rs.getInt(1);
                }
            }

            // STEP 3: Save all players
            String playerSql = "INSERT INTO team_members(team_id, player_name, player_game_id, player_role) VALUES (?, ?, ?, ?)";

            playerPst = con.prepareStatement(playerSql);

            for (int i = 1; i <= teamSize; i++) {

                String playerName = request.getParameter("playerName" + i);
                String playerId = request.getParameter("playerId" + i);
                String playerRole = request.getParameter("playerRole" + i);

                playerPst.setInt(1, teamId);
                playerPst.setString(2, playerName);
                playerPst.setString(3, playerId);
                playerPst.setString(4, playerRole);

                playerPst.executeUpdate();
            }

            // SUCCESS → redirect
            response.sendRedirect("success.jsp");

        } catch (Exception e) {
            e.printStackTrace();

            // ERROR → redirect
            response.sendRedirect("error.jsp");

        } finally {
            try {
                if (rs != null) rs.close();
                if (pst != null) pst.close();
                if (playerPst != null) playerPst.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}