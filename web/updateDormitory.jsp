<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>更新宿舍信息</title>
    <script type="application/javascript" src="/js/jquery.js"></script>
    <script src="/bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="/layui/layui.js" type="text/javascript"></script>
    <script src="/js/custom/modifyDormitory.js"></script>

    <link href="/bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css"/>
    <link href="/layui/css/layui.css" rel="stylesheet" type="text/css"/>
    <style>
        .custom_input_width {
            width: 300px;
        }

        .custom-font-color-red {
            color: red;
        }

        .layui-form-label {
            width: 140px !important;
        }

        .layui-input-block {
            margin-left: 10px !important;
            display: inline-block;
        }

        .layui-form {
            padding: 20px;
        }

        .sumit-btn-parent{
            width: 100%;
            text-align: center;
        }
    </style>
</head>

<body>
<div class="layuimini-container">
    <div class="layuimini-main">
        <form class="layui-form" action="" lay-filter="example">
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>宿舍编号：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="dormitoryId" id="dormitoryId" lay-verify="dormitoryId" readonly value="${dormitory.dormitoryId}" autocomplete="off" placeholder="请输入宿舍编号" class="layui-input" onblur="checkDoemitoryIsExisted()"/>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>宿舍名称：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="dormitoryName" id="dormitoryName" value="${dormitory.dormitoryName}" lay-verify="deptName" autocomplete="off" placeholder="请输入宿舍名称"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item layui-form-text">
                <label class="layui-form-label">备注：</label>
                <div class="layui-input-block custom_input_width">
                    <textarea name="remark" id="remark" placeholder="请输入备注" class="layui-textarea">${dormitory.remark}</textarea>
                </div>
            </div>
            <div class="layui-form-item sumit-btn-parent">
                <div class="layui-input-block">
                    <button class="layui-btn" lay-submit="" lay-filter="form">更新</button>
                    <button type="reset" class="layui-btn layui-btn-primary">重置</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>

</html>

