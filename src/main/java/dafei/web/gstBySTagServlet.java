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

@WebServlet("/gstBySTagServlet")
public class gstBySTagServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String fTag = request.getParameter("fTag");
        String sTag = request.getParameter("sTag");
        foodImageInformationService cs = new foodImageInformationService();
        List<foodImageInformation> result = cs.getBySTag(Integer.parseInt(fTag),Integer.parseInt(sTag));


        request.setAttribute("result",result);
        request.setAttribute("currentFTag", Integer.parseInt(fTag));
        request.setAttribute("currentSTag", Integer.parseInt(sTag));
        int tagNum = Integer.parseInt(fTag);
        if(tagNum==1)   request.getRequestDispatcher("/mainPage_grain.jsp").forward(request, response);
        else if(tagNum==2)  request.getRequestDispatcher("/mainPage_vegetable.jsp").forward(request, response);
        else if(tagNum==3)  request.getRequestDispatcher("/mainPage_bread.jsp").forward(request, response);
        else if(tagNum==4)  request.getRequestDispatcher("/mainPage_snack.jsp").forward(request, response);
        else if(tagNum==5)  request.getRequestDispatcher("/mainPage_soupAndPorridge.jsp").forward(request, response);
        else if(tagNum==6)  request.getRequestDispatcher("/mainPage_barbecue.jsp").forward(request, response);
        else if(tagNum==7)  request.getRequestDispatcher("/mainPage_egg.jsp").forward(request, response);
        else if(tagNum==8)  request.getRequestDispatcher("/mainPage_dessert.jsp").forward(request, response);
        else if(tagNum==9)  request.getRequestDispatcher("/mainPage_beanProducts.jsp").forward(request, response);
        else if(tagNum==10)  request.getRequestDispatcher("/mainPage_seaFood.jsp").forward(request, response);
        else if(tagNum==11)  request.getRequestDispatcher("/mainPage_friedFood.jsp").forward(request, response);
        else if(tagNum==12)  request.getRequestDispatcher("/mainPage_meat.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
