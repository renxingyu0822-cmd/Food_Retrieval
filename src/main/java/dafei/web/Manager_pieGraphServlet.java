package dafei.web;

import dafei.pojo.Consumer;
import dafei.pojo.ImageCount;
import dafei.service.ConsumerService;
import dafei.service.foodImageInformationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/Manager_pieGraphServlet")
public class Manager_pieGraphServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");


        foodImageInformationService ds = new foodImageInformationService();
        List<ImageCount> result = null;


        result = ds.getCountMessage();


        request.setAttribute("results",result);

        //图
        int size = result.size();
        //柱状图两个数组
        List<String> histogramText = new ArrayList<String>();
        for(int i = 0;i<size;i++)
        {
            histogramText.add(result.get(i).getTagName()) ;
        }

        List<Integer> histogramData = new ArrayList<Integer>();
        for(int i = 0;i<size;i++)
        {
            histogramData.add(result.get(i).getNum()) ;
        }


        request.setAttribute("histogramText",histogramText);
        request.setAttribute("histogramData",histogramData);
        int tes = 5;
        request.setAttribute("test",tes);




        request.getRequestDispatcher("ManagermainPage_showPieGraph.jsp").forward(request,response);


    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
