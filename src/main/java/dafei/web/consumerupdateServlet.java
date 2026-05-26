package dafei.web;

import dafei.pojo.Consumer;
import dafei.service.ConsumerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/consumerupdateServlet")
public class consumerupdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        String consumerName = request.getParameter("consumerName");
        String password = request.getParameter("password");
        int gender = Integer.parseInt(request.getParameter("gender"));
        int age = Integer.parseInt(request.getParameter("age"));
        int consumerGrade = Integer.parseInt(request.getParameter("consumerGrade"));
        int consumerId = Integer.parseInt(request.getParameter("consumerId"));
        int money = Integer.parseInt(request.getParameter("money"));
        ConsumerService cs = new ConsumerService();
        Consumer newConsumer = new Consumer(consumerId,consumerName,gender,age,consumerGrade,password,money);
        cs.consumerupdate(newConsumer);
        Consumer result = cs.selectById(consumerId);
        request.setAttribute("result",result);
        request.getRequestDispatcher("/userProfile.jsp").forward(request,response);

    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
