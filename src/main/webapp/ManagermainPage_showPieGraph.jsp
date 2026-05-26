<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <title>分户资产</title>
    <script src="https://cdn.jsdelivr.net/npm/echarts@5.4.2/dist/echarts.min.js"></script>

</head>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 0;
    }
    .header {
        background-color: #f1f1f1;
        padding: 20px;
        text-align: center;
        position: relative;
    }
    .header .user-icons {
        position: absolute;
        top: 20px;
        right: 20px;
        font-size: 32px;
    }
    .header .user-icons a {
        color: #333;
        text-decoration: none;
        margin-left: 15px;
    }
    .header .user-icons a:hover {
        color: #7e7d75;
    }
    .logout-button {
        position: absolute;
        top: 20px;
        right: 20px;
        background-color: #d9534f;
        color: #fff;
        padding: 10px 20px;
        font-size: 14px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        text-decoration: none;
    }
    .logout-button:hover {
        background-color: #c9302c;
    }

    .search-bar input[type="text"] {
        width: 600px; /* 设置搜索框宽度 */
        padding: 10px;
        font-size: 16px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .search-bar button {
        padding: 10px 20px;
        font-size: 16px;
        background-color: #0b0c0a;
        color: #fff;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        margin-left: 10px;
    }
    .search-bar button:hover {
        background-color: #7e7d75;
    }
    .topnav {
        overflow: hidden;
        background-color: #333;
    }
    .topnav a {
        float: left;
        display: block;
        color: #f2f2f2;
        text-align: center;
        padding: 20px 25px;
        text-decoration: none;
    }
    .topnav a:hover {
        background-color: #ddd;
        color: black;
    }

    .image-grid img {
        width: 320px;
        height: 240px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    .icons {
        margin-top: 5px;
    }
    .icons .icon {
        cursor: pointer;
        margin: 0 5px;
        font-size: 20px;
        text-decoration: none;
        color: inherit;
    }
    .header {
        background-color: #f1f1f1;
        padding: 20px;
        text-align: center;
    }
    .topnav {
        overflow: hidden;
        background-color: #333;
    }
    .topnav a {
        float: left;
        display: block;
        color: #f2f2f2;
        text-align: center;
        padding: 14px 16px;
        text-decoration: none;
    }
    .topnav a:hover {
        background-color: #ddd;
        color: black;
    }

    th {
        background-color: rgba(19, 17, 25, 0.89);
        color: white;
    }

    table{
        text-align: left;
        margin-left: 300px;
        margin-right: 300px;
    }
    tr:hover {background-color: rgba(126, 125, 117, 0.52);}
    tr:nth-child(even) {background-color: rgba(195, 191, 205, 0.27);}
    p.norm{

        margin-left: 300px;
    }
    p.thick {
        display: inline;
        font-weight: bold;
    }
    p.rightThick{
        /*display: inline-block;*/
        text-align: right;
        font-weight: bold;
    }

</style>
<body>
<div class="header">
    <h1>欢迎来到管理员界面</h1>
    <%
        String managerName = null;
        Cookie[] cookies = request.getCookies();
        if (cookies != null) {
            for (Cookie cookie : cookies) {
                if ("managerName".equals(cookie.getName())) {
                    managerName = cookie.getValue();
                }
            }
        }
        if (managerName == null) {
            response.sendRedirect("loginMain.jsp"); return; // 如果用户未登录，重定向到登录页面
        }
    %>
    <h2>欢迎，管理员<%= managerName %></h2>

    <a href="loginMain.jsp" class="logout-button">退出登录</a>
</div>

<div class="topnav">
    <a href="/foodRetrieval/ManagerAllPicturesServlet">图片管理</a>
    <a href="/foodRetrieval/selectAllConsumerServlet">用户管理</a>
    <a href="/foodRetrieval/Manager_pieGraphServlet">图片统计图查询</a>
</div>



<h2 align="middle">图片数据 柱状图</h2>
<div id="main2" style="width: 100%;height:400px;"></div>
<script type="text/javascript">
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main2'));


    // 指定图表的配置项和数据
    var histogramText = [];
    <%
    int i = 0;
    List<String> stuList1 = (List<String>) request.getAttribute("histogramText");

    System.out.println(stuList1);
   for(i = 0; i < stuList1.size(); i++) {%>
    histogramText[<%=i%>] = "<%=(String)stuList1.get(i)%>";
    <% }%>


    var histogramData = [];
    <%
    int j=0;
    List<Double> stuList2 = (List<Double>) request.getAttribute("histogramData");
    System.out.println(stuList2);
   for(j = 0; j < stuList2.size(); j++) {
   %>
    histogramData[<%=j%>] = <%= stuList2.get(j)%>;

    <% }
    %>


    var option = {
        title: {
            text:'柱状图'
        },
        tooltip: {},
        legend: {
            data: ['资产']
        },
        xAxis: {
            data: histogramText
        },
        yAxis: {},
        series: [
            {
                name: '图片数量',
                type: 'bar',
                data: histogramData
            }
        ]
    };

    // 使用刚指定的配置项和数据显示图表。
    myChart.setOption(option);
</script>



<h2 align="middle">图片数据 饼图</h2>
<div id="main1" style="width: 100%;height:400px;"></div>
<script type="text/javascript">
    // 基于准备好的dom，初始化echarts实例
    var myChart = echarts.init(document.getElementById('main1'));


    // 指定图表的配置项和数据
    var option2 = {
        title: {
            text: '图片数据饼状图',
            subtext: '按类统计',
            left: 'center'
        },
        tooltip: {
            trigger: 'item'
        },
        legend: {
            orient: 'vertical',
            left: 'left'
        },
        series: [
            {
                name: 'Access From',
                type: 'pie',
                radius: '50%',
                data: [],
                emphasis: {
                    itemStyle: {
                        shadowBlur: 10,
                        shadowOffsetX: 0,
                        shadowColor: 'rgba(0, 0, 0, 0.5)'
                    }
                }
            }
        ]
    };

    var series_data = "";


    <%
    for(i = 0; i < stuList1.size(); i++) {%>
    option2.series[0].data.push({value:<%= stuList2.get(i)%>,name:"<%=(String)stuList1.get(i)%>"})
    <% }%>

    // 使用刚指定的配置项和数据显示图表。
    myChart.setOption(option2);

</script>


</form>
</body>
</html>
