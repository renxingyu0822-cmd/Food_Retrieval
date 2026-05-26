package dafei.web;

import dafei.pojo.foodImageInformation;
import dafei.service.consumerCollectionsService;
import dafei.service.foodImageInformationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/friendShareImageServlet")
public class friendShareImageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String friendId1 = request.getParameter("friendId1");
        String friendId2 = request.getParameter("friendId2");
        String friendName = request.getParameter("friendName");


        foodImageInformationService cs = new foodImageInformationService();
        List<foodImageInformation> result = cs.getByfriendsId(Integer.parseInt(friendId1),Integer.parseInt(friendId2));

        request.setAttribute("result",result);
        request.setAttribute("friendName",friendName);
        request.getRequestDispatcher("/Consumer_showFriendsImage.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
