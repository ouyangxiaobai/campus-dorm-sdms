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
    <script src="/js/custom/tempRecord.js"></script>
    <link href="/bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css"/>
    <link href="/layui/css/layui.css" rel="stylesheet" type="text/css"/>
    <link href="/css/style.css" rel="stylesheet" type="text/css"/>
</head>

<body>
<div class="place">
    <span>位置：</span>
    <ul class="placeul">
        <li><a href="/index">首页</a></li>
        <li><a href="#">宿舍管理</a></li>
        <li><a href="/tempRecord">体温登记</a></li>
    </ul>
</div>

<div class="formbody">
    <div class="formtitle"><span>体温登记</span></div>
    <form class="forminfo" action="/TempRecordController.do?action=add" method="post">
        <div class="form-group">
            <label for="recordDate">日期</label>
            <div class="tempinput">
                <input type="text" name="recordDate" class="form-control" id="recordDate" placeholder="请选择日期">
            </div>
        </div>
        <div class="form-group">
            <label for="stuId">学号</label>
            <div class="tempinput">
                <input type="text" name="stuId" class="form-control" id="stuId" placeholder="请填写学号" onblur="getStuInfo()">
            </div>
        </div>
        <div class="form-group">
            <label for="stuTemp">体温（必填）</label>
            <div class="tempinput">
                <input type="text" name="stuTemp" class="form-control" id="stuTemp" placeholder="请填写今日体温">
            </div>
        </div>
        <div class="form-group">
            <label>是否出现咳嗽等症状？（必填）</label>
            <div class="radio tempinput">
                <label>
                    <input type="radio" name="symptom1" id="symptom1_1" value="1" aria-label="...">是
                </label>
            </div>
            <div class="radio tempinput">
                <label>
                    <input type="radio" name="symptom1" id="symptom1_2" value="0" aria-label="...">否
                </label>
            </div>
        </div>
        <div class="form-group">
            <label>是否出现气促等症状？（必填）</label>
            <div class="radio tempinput">
                <label>
                    <input type="radio" name="symptom2" id="symptom2_1" value="1" aria-label="...">是
                </label>
            </div>
            <div class="radio tempinput">
                <label>
                    <input type="radio" name="symptom2" id="symptom2_2" value="0" aria-label="...">否
                </label>
            </div>
        </div>
        <div class="tempinput">
            <div class="text-right">
                <button type="submit" class="btn btn-default">确认提交</button>
            </div>
        </div>
    </form>
</div>
</body>
</html>

