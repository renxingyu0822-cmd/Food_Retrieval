package dafei.web;


import dafei.service.friendListService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/consumerRemoveFriendServlet")
public class consumerRemoveFriendServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String relationshipId = request.getParameter("relationshipId");
        friendListService cs = new friendListService();
        cs.deleteByRelationship(Integer.parseInt(relationshipId));
        cs.deleteRelationshipInSharedpicture(Integer.parseInt(relationshipId));
        int friendId1 = Integer.parseInt(request.getParameter("friendId1"));
        int friendId2 = Integer.parseInt(request.getParameter("friendId2"));

        int relationshipId2 = cs.getRelationshipIdByFriendsId(friendId2,friendId1);
        cs.deleteByRelationship(relationshipId2);
        cs.deleteRelationshipInSharedpicture(relationshipId2);


        int delete = 1;
        request.setAttribute("delete",delete);

        request.getRequestDispatcher("/mainPage.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
