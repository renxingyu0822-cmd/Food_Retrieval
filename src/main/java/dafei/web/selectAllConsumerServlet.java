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

@WebServlet("/selectAllConsumerServlet")
public class selectAllConsumerServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ConsumerService service = new ConsumerService();
        List<Consumer> consumers = service.selectAll();
        System.out.println(consumers);
        request.setAttribute("consumers",consumers);
        request.getRequestDispatcher("Manager_manageAllConsumer.jsp").forward(request,response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
