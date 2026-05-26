package dafei.web;

import dafei.service.ConsumerService;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

@WebServlet("/ConsumerAvatarUploadServlet")
@MultipartConfig(maxFileSize = 5 * 1024 * 1024)
public class ConsumerAvatarUploadServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String consumerId = request.getParameter("consumerId");
        Part filePart = request.getPart("avatar");

        if (filePart == null || filePart.getSize() == 0 || consumerId == null) {
            response.sendRedirect(request.getContextPath()
                    + "/ConsumerPersonalMessageServlet?id=" + consumerId + "&avatarError=1");
            return;
        }

        String contentType = filePart.getContentType();
        if (contentType == null || !contentType.startsWith("image/")) {
            response.sendRedirect(request.getContextPath()
                    + "/ConsumerPersonalMessageServlet?id=" + consumerId + "&avatarError=1");
            return;
        }

        String ext = contentType.contains("png") ? ".png"
                   : contentType.contains("gif") ? ".gif" : ".jpg";

        String avatarDir = getServletContext().getRealPath("/avatars");
        new File(avatarDir).mkdirs();

        String filename = "avatar_" + consumerId + ext;
        File dest = new File(avatarDir, filename);

        try (InputStream in = filePart.getInputStream()) {
            Files.copy(in, dest.toPath(), StandardCopyOption.REPLACE_EXISTING);
        }

        String relativePath = "avatars/" + filename;
        new ConsumerService().updateAvatar(Integer.parseInt(consumerId), relativePath);

        response.sendRedirect(request.getContextPath()
                + "/ConsumerPersonalMessageServlet?id=" + consumerId + "&avatarUpdated=1");
    }
}
