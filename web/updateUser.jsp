<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>修改学生信息</title>
    <script type="application/javascript" src="/js/jquery.js"></script>
    <script src="/bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="/layui/layui.js" type="text/javascript"></script>
    <script src="/js/custom/modifyUserInfo.js"></script>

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

        .sumit-btn-parent {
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
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>用户名：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" name="id" id="id" value="${user.id}" lay-verify="id"/>
                    <input type="text" name="userName" id="userName" value="${user.userName}" lay-verify="userName" autocomplete="off"
                           placeholder="请填写用户名" readonly="readonly"
                           class="layui-input"/>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>用户密码：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="password" name="password" id="password" value="${user.password}" lay-verify="password" autocomplete="off"
                           placeholder="请填写密码"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>用户密码：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="password" name="password2" id="password2" value="${user.password}" lay-verify="password2" autocomplete="off"
                           placeholder="请再次填写密码"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>真实姓名：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="realName" id="realName" lay-verify="realName" value="${user.realName}" autocomplete="off"
                           placeholder="请填写真实姓名"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>联系方式：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="phone" id="phone" lay-verify="phone" value="${user.phone}"  autocomplete="off"
                           placeholder="请填写联系方式"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>用户角色：</label>
                <div class="layui-input-block custom_input_width">
                    <select name="role" id="role" lay-verify="role">
                        <option id="role1" value="1"  ${user.role eq "1"?"selected":""} >超级管理员</option>
                        <option id="role3" value="2"  ${user.role eq "2"?"selected":""}>宿舍管理员</option>
                        <option id="role4" value="3"  ${user.role eq"3"?"selected":""}>学生</option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item layui-form-text">
                <label class="layui-form-label">备注：</label>
                <div class="layui-input-block custom_input_width">
                    <textarea name="remark" id="remark" placeholder="请输入备注" class="layui-textarea">${user.remark}</textarea>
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
