package dafei.web;

import dafei.pojo.Message;
import dafei.service.MessageService;
import dafei.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/CheckNewMessagesServlet")
public class CheckNewMessagesServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        String consumerId = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null)
            for (Cookie c : cookies)
                if ("consumerId".equals(c.getName())) consumerId = c.getValue();
        if (consumerId == null) { response.setStatus(401); return; }

        String afterId = request.getParameter("afterId");
        int after = afterId != null ? Integer.parseInt(afterId) : 0;

        java.util.Map<String, Object> params = new java.util.HashMap<String, Object>();
        params.put("receiverId", Integer.parseInt(consumerId));
        params.put("afterId", after);

        SqlSession session = SqlSessionFactoryUtils.getSqlSessionFactory().openSession();
        List<Message> msgs = session.selectList("dafei.mapper.MessageMapper.getInboxSince", params);
        session.close();

        PrintWriter out = response.getWriter();
        out.print("[");
        for (int i = 0; i < msgs.size(); i++) {
            Message m = msgs.get(i);
            if (i > 0) out.print(",");
            String img = m.getImageData() != null ? escape(m.getImageData()) : "";
            out.printf("{\"messageId\":%d,\"senderId\":%d,\"senderName\":\"%s\",\"content\":\"%s\",\"imageData\":\"%s\"}",
                    m.getMessageId(), m.getSenderId(), escape(m.getSenderName()), escape(m.getContent()), img);
        }
        out.print("]");
    }

    private String escape(String s) {
        if (s == null) return "";
        return s.replace("\\","\\\\").replace("\"","\\\"").replace("\n","\\n").replace("\r","");
    }
}
