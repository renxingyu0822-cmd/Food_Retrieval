package dafei.web;

import dafei.pojo.foodImageInformation;
import dafei.service.foodImageInformationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ManagerAllPicturesServlet")
public class ManagerAllPicturesServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        foodImageInformationService cs = new foodImageInformationService();
        List<foodImageInformation> result = cs.getAllImage();


        request.setAttribute("result",result);

        request.getRequestDispatcher("ManagermainPage_pictureManagement.jsp").forward(request, response);




    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
