package dafei.web;

import dafei.pojo.Consumer;
import dafei.pojo.friendList;
import dafei.pojo.newfriend;
import dafei.service.ConsumerService;
import dafei.service.friendListService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/addFriendServlet")
public class addFriendServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        int friendId1 = Integer.parseInt(request.getParameter("friendId1"));
        int friendId2 = Integer.parseInt(request.getParameter("friendId2"));

        newfriend f1 = new newfriend(friendId1,friendId2);
        newfriend f2 = new newfriend(friendId2,friendId1);

        friendListService cs = new friendListService();
        cs.addFriends(f1);
        cs.addFriends(f2);

        int add=1;

        request.setAttribute("add",add);

        request.getRequestDispatcher("/mainPage.jsp").forward(request,response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
