package dafei.web;


import dafei.pojo.Consumer;
import dafei.service.ConsumerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/consumerLoginServlet")
public class consumerLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        String consumerName = request.getParameter("consumerName");
        String password = request.getParameter("password");
        ConsumerService cs = new ConsumerService();
        Consumer result = cs.selectByPassword(consumerName,password);
//        System.out.println(result);
        request.setAttribute("result",result);
        if(result!=null)
        {
            String id = String.valueOf(result.getConsumerId());
            Cookie cookieId = new Cookie("consumerId",id);
            Cookie cookieName = new Cookie("consumerName",consumerName);
            response.addCookie(cookieId);
            response.addCookie(cookieName);
            response.sendRedirect(request.getContextPath() + "/mainPage.jsp");
        }
        else
        {
            response.sendRedirect(request.getContextPath() + "/loginMain.jsp");
        }


    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
