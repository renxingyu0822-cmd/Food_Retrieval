package dafei.web;

import dafei.pojo.newfriend;
import dafei.service.friendListService;

import javax.servlet.AsyncContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import okhttp3.*;
import com.google.gson.Gson;
import com.google.gson.JsonObject;



@WebServlet(urlPatterns = "/SearchPictureServlet", asyncSupported = true)
public class SearchPictureServlet extends HttpServlet {
    protected void doPost(HttpServletRequest rr, HttpServletResponse rp) throws ServletException, IOException {

        rp.setContentType("text/html;charset=utf-8");
        String question = rr.getParameter("query");
        // 启动异步上下文
        AsyncContext asyncContext = rr.startAsync();



        OkHttpClient client = new OkHttpClient();


        // API URL
        String url = "http://localhost:8443/query_chroma";

        // Request body
        JsonObject json = new JsonObject();
        json.addProperty("query",question); // Replace "你的查询内容" with your actual query

        RequestBody body = RequestBody.create(
                json.toString(),
                MediaType.get("application/json; charset=utf-8")
        );

        // Build request
        Request req = new Request.Builder()
                .url(url)
                .post(body)
                .build();

//        System.out.println("开始打印：");
//        System.out.println(req);


        // Send request
        client.newCall(req).enqueue(new Callback() {
            @Override
            public void onFailure(Call call, IOException e) {
                e.printStackTrace();
            }

            @Override
            public void onResponse(Call call, Response response) throws IOException {
                // 请求成功时处理响应
                if (response.isSuccessful()) {
                    String responseBody = response.body().string();
                    System.out.println("Response: " + responseBody);

                    //获取名称】
                    String input = responseBody;
                    // 创建一个列表来存储转换后的路径
                    List<String> paths = new ArrayList<>();

                    // 使用正则表达式提取路径
                    Pattern pattern = Pattern.compile("\"path\":\"\\.(/FoodDatabase\\\\[^\"]+)\"");
                    Matcher matcher = pattern.matcher(input);
                    System.out.println(matcher);

                    while (matcher.find()) {
                        // 获取提取的路径
                        String path = matcher.group(1);
                        // 替换反斜杠为正斜杠并修改路径前缀
                        System.out.println(path);
                        String unixPath = path.replace("\\\\", "/").replaceFirst("/FoodDatabase", "FoodDatabase2");
                        // 添加到列表中
                        paths.add(unixPath);
                    }

                    // 输出转换后的路径
                    for (String path : paths) {
                        System.out.println(path);
                    }
                    asyncContext.getRequest().setAttribute("paths", paths);
                    asyncContext.getRequest().setAttribute("re", responseBody);
                    asyncContext.getRequest().setAttribute("query", question);
                    asyncContext.dispatch("/mainPage2.jsp");
                } else {
                    // 请求失败时设置错误消息并转发到错误页面
                    System.out.println("Request failed. Response code: " + response.code());
                    asyncContext.getRequest().setAttribute("errorMessage", "请求失败，响应码: " + response.code());
                    asyncContext.dispatch("/errorPage.jsp");
                }
            }
        });


    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        this.doPost(request,response);
    }
}
