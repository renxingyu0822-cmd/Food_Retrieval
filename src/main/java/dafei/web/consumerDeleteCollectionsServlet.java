package dafei.web;

import dafei.pojo.ConsumerCollections;
import dafei.pojo.foodImageInformation;
import dafei.service.consumerCollectionsService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/consumerDeleteCollectionsServlet")
public class consumerDeleteCollectionsServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");

        String consumerId = request.getParameter("consumerId");
        String imageId = request.getParameter("imageId");
        int delete=1;

        //查找是否重复
        consumerCollectionsService cs = new consumerCollectionsService();
        ConsumerCollections search = cs.repeatOrNot(Integer.parseInt(consumerId),Integer.parseInt(imageId));
        if(search!=null)
        {
            cs.deleteById(Integer.parseInt(consumerId),Integer.parseInt(imageId));
        }

        //获取用户信息
        List<foodImageInformation> result = cs.selectByConsumerId(Integer.parseInt(consumerId));

        request.setAttribute("result",result);
        request.setAttribute("delete",delete);

        request.getRequestDispatcher("/Consumer_consumerCollections.jsp").forward(request, response);



    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
