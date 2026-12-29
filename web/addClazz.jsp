<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>添加学生</title>
    <script type="application/javascript" src="/js/jquery.js"></script>
    <script src="/bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="/layui/layui.js" type="text/javascript"></script>

    <script src="/js/custom/addClazz.js"></script>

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
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>班级编号：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="isModify"/>
                    <input type="text" name="clazzId" id="clazzId" lay-verify="clazzId" autocomplete="off" placeholder="请输入班级编号"
                           class="layui-input" onblur="checkDoemitoryIsExisted()"/>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>班级名称：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="clazzName" id="clazzName" lay-verify="clazzName" autocomplete="off" placeholder="请输入班级名称"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择所属院系：</label>
                <div class="layui-input-block custom_input_width">
                    <select name="department" id="department" lay-filter="department" lay-verify="department">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择所属专业：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="majorId">
                    <select name="major" id="major" lay-filter="major" lay-verify="major">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item layui-form-text">
                <label class="layui-form-label">备注：</label>
                <div class="layui-input-block custom_input_width">
                    <textarea name="remark" id="remark" placeholder="请输入备注" class="layui-textarea"></textarea>
                </div>
            </div>
            <div class="layui-form-item sumit-btn-parent">
                <div class="layui-input-block">
                    <button class="layui-btn" lay-submit="" lay-filter="form">提交</button>
                    <button type="reset" class="layui-btn layui-btn-primary">重置</button>
                </div>
            </div>
        </form>
    </div>
</div>
</body>

</html>
