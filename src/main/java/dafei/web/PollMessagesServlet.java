package dafei.web;

import dafei.pojo.Message;
import dafei.service.MessageService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/PollMessagesServlet")
public class PollMessagesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        String friendId = request.getParameter("friendId");
        String afterId  = request.getParameter("afterId");
        String consumerId = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie c : cookies) {
                if ("consumerId".equals(c.getName())) consumerId = c.getValue();
            }
        }
        if (consumerId == null || friendId == null) { response.setStatus(401); return; }

        int after = afterId != null ? Integer.parseInt(afterId) : 0;
        List<Message> msgs = new MessageService().getNewMessages(
                Integer.parseInt(consumerId), Integer.parseInt(friendId), after);

        PrintWriter out = response.getWriter();
        out.print("[");
        for (int i = 0; i < msgs.size(); i++) {
            Message m = msgs.get(i);
            if (i > 0) out.print(",");
            String imgData = m.getImageData() != null ? escape(m.getImageData()) : "";
            out.printf("{\"messageId\":%d,\"senderId\":%d,\"senderName\":\"%s\",\"content\":\"%s\",\"sentAt\":\"%s\",\"imageData\":\"%s\",\"imageRef\":%d}",
                    m.getMessageId(), m.getSenderId(),
                    escape(m.getSenderName()), escape(m.getContent()), m.getSentAt(),
                    imgData, m.getImageRef());
        }
        out.print("]");
    }

    private String escape(String s) {
        if (s == null) return "";
        return s.replace("\\", "\\\\").replace("\"", "\\\"")
                .replace("\n", "\\n").replace("\r", "");
    }
}
