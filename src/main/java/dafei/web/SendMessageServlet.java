package dafei.web;

import dafei.service.MessageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/SendMessageServlet")
public class SendMessageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String friendId = request.getParameter("friendId");
        String content  = request.getParameter("content");
        String consumerId = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("consumerId".equals(c.getName())) consumerId = c.getValue();
            }
        }
        if (consumerId == null || friendId == null || content == null || content.trim().isEmpty()) {
            response.setStatus(400);
            return;
        }
        new MessageService().send(Integer.parseInt(consumerId), Integer.parseInt(friendId), content.trim());
        response.setStatus(200);
    }
}
