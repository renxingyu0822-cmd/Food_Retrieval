package dafei.web;

import dafei.pojo.Manager;
import dafei.service.ManagerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/managerLoginServlet")
public class managerLoginServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("text/html;charset=utf-8");
        String managerName = request.getParameter("managerName");
        String managerPassword = request.getParameter("managerPassword");
        ManagerService ms = new ManagerService();
        Manager result = ms.selectByManagerId(managerName,managerPassword);
        request.setAttribute("result",result);
//        System.out.println(result);
        if(result!=null)
        {
            Cookie cookieName = new Cookie("managerName",managerName);
            response.addCookie(cookieName);
            response.sendRedirect(request.getContextPath() + "/ManagermainPage.jsp");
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
