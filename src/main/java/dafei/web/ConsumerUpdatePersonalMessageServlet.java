package dafei.web;


import dafei.pojo.Consumer;
import dafei.service.ConsumerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/ConsumerUpdatePersonalMessageServlet")
public class ConsumerUpdatePersonalMessageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        response.setContentType("text/html;charset=utf-8");
        String consumerId = request.getParameter("id");
        ConsumerService cs = new ConsumerService();
        Consumer result = cs.selectById(Integer.parseInt(consumerId));
        request.setAttribute("result",result);
        request.getRequestDispatcher("/modifyUserInfo.jsp").forward(request,response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
