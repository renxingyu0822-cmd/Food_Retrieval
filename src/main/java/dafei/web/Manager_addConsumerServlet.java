package dafei.web;

import dafei.pojo.Consumer;
import dafei.service.ConsumerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/Manager_addConsumerServlet")
public class Manager_addConsumerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String consumerName = request.getParameter("consumerName");
        String password = request.getParameter("password");
        int gender = Integer.parseInt(request.getParameter("gender"));
        int age = Integer.parseInt(request.getParameter("age"));
        int consumerGrade = Integer.parseInt(request.getParameter("consumerGrade"));
        ConsumerService cs = new ConsumerService();
        Consumer newConsumer = new Consumer(consumerName,gender,age,consumerGrade,password,0);
        cs.add(newConsumer);
        List<Consumer> consumers = cs.selectAll();
        request.setAttribute("consumers",consumers);
        request.getRequestDispatcher("Manager_manageAllConsumer.jsp").forward(request,response);

    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
