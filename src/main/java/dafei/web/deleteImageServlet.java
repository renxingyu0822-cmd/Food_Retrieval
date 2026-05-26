package dafei.web;


import dafei.pojo.Consumer;
import dafei.pojo.foodImageInformation;
import dafei.service.ConsumerService;
import dafei.service.foodImageInformationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/deleteImageServlet")
public class deleteImageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        String imageId = request.getParameter("imageId");

        foodImageInformationService cs = new foodImageInformationService();

        boolean isDeleted = cs.deleteByImageId(Integer.parseInt(imageId));

        List<foodImageInformation> result = cs.getAllImage();
        request.setAttribute("result",result);

        int success=0;


        if (isDeleted) {
            success=1;
            request.setAttribute("success",success);
        } else {
            request.setAttribute("success",success);
        }

        request.getRequestDispatcher("ManagermainPage_pictureManagement.jsp").forward(request, response);

    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
