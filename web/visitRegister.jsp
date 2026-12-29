<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>无标题文档</title>
    <script type="application/javascript" src="/js/jquery.js"></script>
    <script src="/bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="/layui/layui.js" type="text/javascript"></script>

    <%--<script src="/js/custom/visitRegister.js"></script>--%>

    <link href="/bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css"/>
    <link href="/layui/css/layui.css" rel="stylesheet" type="text/css"/>
    <link href="/css/style.css" rel="stylesheet" type="text/css"/>

    <script type="text/javascript">
        $(function () {
            //页面加载的时候
            $.getJSON("/DormitoryController.do?action=list",function (result) {
                for(var i=0;i<result.length;i++){
                   var d=result[i];
                   $("#dormitory_id").append("<option value='"+d.dormitoryId+"'>"+d.dormitoryName+"</option>");
                }
            });
        });
    </script>
</head>

<body>

<div class="place">
    <span>位置：</span>
    <ul class="placeul">
        <li><a href="/index">首页</a></li>
        <li><a href="#">宿舍管理</a></li>
        <li><a href="/visitRegister">来访登记</a></li>
    </ul>
</div>

<div class="formbody">
    <div class="formtitle"><span>来访登记</span></div>
    <form class="forminfo" action="/VisitRecordController.do?action=add" method="post">
        <div class="form-group">
            <label for="stuId">学号</label>
            <div class="tempinput">
                <input type="text" name="stuId" class="form-control" id="stuId" placeholder="请填写学号" onblur="getStuInfo()"/>
            </div>
        </div>
        <div class="form-group">
            <label for="dormitory_id">宿舍</label>
            <div class="tempinput">
                <select class="form-control" name="dormitoryId" id="dormitory_id">
                    <option value="">请选择宿舍</option>
                </select>
            </div>
        </div>
        <div class="form-group">
            <label for="stuTemp">体温（必填）</label>
            <div class="tempinput">
                <input type="text" name="stuTemp" class="form-control" id="stuTemp" placeholder="请填写今日体温">
            </div>
        </div>
        <div class="form-group">
            <label for="recordDate">来访日期</label>
            <div class="tempinput">
                <input type="date" name="recordDate" class="form-control" id="recordDate" placeholder="请选择日期">
            </div>
        </div>
        <div class="tempinput">
            <div class="text-right">
                <button type="submit" class="btn btn-default">提交登记</button>
            </div>
        </div>
    </form>
</div>
</body>
</html>
