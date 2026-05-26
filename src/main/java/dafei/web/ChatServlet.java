package dafei.web;

import dafei.pojo.Consumer;
import dafei.pojo.Message;
import dafei.service.ConsumerService;
import dafei.service.MessageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ChatServlet")
public class ChatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String friendId = request.getParameter("friendId");
        String consumerId = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("consumerId".equals(c.getName())) consumerId = c.getValue();
            }
        }
        if (consumerId == null || friendId == null) {
            response.sendRedirect("loginMain.jsp");
            return;
        }
        ConsumerService cs = new ConsumerService();
        Consumer friend = cs.selectById(Integer.parseInt(friendId));
        Consumer me     = cs.selectById(Integer.parseInt(consumerId));
        List<Message> history = new MessageService().getHistory(
                Integer.parseInt(consumerId), Integer.parseInt(friendId));

        request.setAttribute("friend", friend);
        request.setAttribute("me", me);
        request.setAttribute("history", history);
        request.setAttribute("myId", Integer.parseInt(consumerId));
        request.getRequestDispatcher("/chat.jsp").forward(request, response);
    }
}
