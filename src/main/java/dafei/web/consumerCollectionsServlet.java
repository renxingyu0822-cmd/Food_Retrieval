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

@WebServlet("/consumerCollectionsServlet")
public class consumerCollectionsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String consumerId = request.getParameter("id");
        consumerCollectionsService cs = new consumerCollectionsService();
        List<foodImageInformation> result = cs.selectByConsumerId(Integer.parseInt(consumerId));



        request.setAttribute("result",result);


      request.getRequestDispatcher("/Consumer_consumerCollections.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
