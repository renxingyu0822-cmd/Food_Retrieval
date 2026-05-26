package dafei.web;

import dafei.pojo.foodImageInformation;
import dafei.pojo.friendList;
import dafei.service.consumerCollectionsService;
import dafei.service.friendListService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/friendListServlet")
public class friendListServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String consumerId = request.getParameter("id");

        friendListService cs = new friendListService();



        List<friendList> result = cs.selectByConsumerId(Integer.parseInt(consumerId));
        request.setAttribute("result",result);


        request.getRequestDispatcher("/Consumer_FriendPage.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
