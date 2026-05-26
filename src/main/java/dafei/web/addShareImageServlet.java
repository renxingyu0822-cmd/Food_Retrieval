package dafei.web;

import dafei.pojo.foodImageInformation;
import dafei.pojo.sharedPicture;
import dafei.service.MessageService;
import dafei.service.foodImageInformationService;
import dafei.service.friendListService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/addShareImageServlet")
public class addShareImageServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String myId    = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null)
            for (Cookie c : cookies)
                if ("consumerId".equals(c.getName())) myId = c.getValue();

        String imageIdStr  = request.getParameter("imageId");
        String friendId1Str = request.getParameter("friendId1"); // friend
        String friendId2Str = request.getParameter("friendId2"); // me (fallback)
        String message     = request.getParameter("message");

        int senderId   = myId != null ? Integer.parseInt(myId)
                       : (friendId2Str != null ? Integer.parseInt(friendId2Str) : 0);
        int friendId   = Integer.parseInt(friendId1Str);
        int imageId    = Integer.parseInt(imageIdStr);

        // 1. save share record
        friendListService fls = new friendListService();
        int relId = fls.getRelationshipIdByFriendsId(senderId, friendId);
        fls.addShareImage(new sharedPicture(relId, imageId));

        // 2. send image as chat message
        foodImageInformation img = new foodImageInformationService().getById(imageId);
        if (img != null) {
            new MessageService().sendImage(senderId, friendId, img.getImageData(), imageId);
        }

        // 3. send optional text message
        if (message != null && !message.trim().isEmpty()) {
            new MessageService().send(senderId, friendId, message.trim());
        }

        response.getWriter().print("{\"ok\":true}");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException { doPost(request, response); }
}
