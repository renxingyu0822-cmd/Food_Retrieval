package dafei.web;

import dafei.pojo.friendList;
import dafei.service.friendListService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/GetFriendsJsonServlet")
public class GetFriendsJsonServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json;charset=UTF-8");
        String consumerId = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null)
            for (Cookie c : cookies)
                if ("consumerId".equals(c.getName())) consumerId = c.getValue();

        if (consumerId == null) { response.setStatus(401); return; }

        List<friendList> friends = new friendListService().selectByConsumerId(Integer.parseInt(consumerId));
        PrintWriter out = response.getWriter();
        out.print("[");
        for (int i = 0; i < friends.size(); i++) {
            friendList f = friends.get(i);
            if (i > 0) out.print(",");
            String av = f.getAvatar() != null ? escape(f.getAvatar()) : "";
            out.printf("{\"friendId\":%d,\"name\":\"%s\",\"relationshipId\":%d,\"friendId2\":%d,\"avatar\":\"%s\"}",
                    f.getFriendId1(), escape(f.getConsumerName()), f.getRelationshipId(), f.getFriendId2(), av);
        }
        out.print("]");
    }

    private String escape(String s) {
        if (s == null) return "";
        return s.replace("\\","\\\\").replace("\"","\\\"");
    }
}
