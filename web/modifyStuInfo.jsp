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
    <script src="/js/custom/modifyStuInfo.js"></script>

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
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>学号：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="stuId" id="stuId" value="${student.stuId}" lay-verify="stuId" autocomplete="off" placeholder="请输入学号" readonly="readonly"
                           class="layui-input"/>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>姓名：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="stuName" id="stuName" value="${student.stuName}" lay-verify="stuName" autocomplete="off" placeholder="请输入姓名"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>性别：</label>
                <div class="layui-input-block">
                    <input type="radio" name="sex" id="man" value="男" title="男" ${student.sex=='男'?'checked':''}  autocomplete="off">
                    <input type="radio" name="sex" id="female" value="女" title="女" ${student.sex=='女'?'checked':''} autocomplete="off">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>籍贯：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="birthplace" id="birthplace" value="${student.birthplace}" lay-verify="birthplace" autocomplete="off" placeholder="请输入籍贯"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>出生年月：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="birthday" id="birthday" value="${student.birthday}" lay-verify="birthday" autocomplete="off" placeholder="请输入出生年月"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>联系方式：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="phoneNumber" id="phoneNumber" value="${student.phoneNumber}" lay-verify="phoneNumber" autocomplete="off" placeholder="请输入联系方式"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>家属姓名：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="kinsfolkName" id="kinsfolkName"  value="${student.kinsfolkName}" lay-verify="kinsfolkName" autocomplete="off" placeholder="请输入家属姓名"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>家属联系方式：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="kinsfolkPhoneNumber" id="kinsfolkPhoneNumber" value="${student.kinsfolkPhoneNumber}" lay-verify="kinsfolkPhoneNumber" autocomplete="off" placeholder="请输入联系方式"
                           class="layui-input">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择院系：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="deptId" value="${deptId}"/>
                    <select name="department" id="department" lay-filter="department" lay-verify="department">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择专业：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="majorId" value="${majorId}"/>
                    <select name="major" id="major" lay-filter="major" lay-verify="major">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择班级：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="clazzId" value="${clazzId}"/>
                    <select name="clazz" id="clazz" lay-verify="clazz">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择年级：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="text" name="grade" value="${student.grade}" id="grade" class="layui-input" readonly="readonly"
                           placeholder="请选择年级" lay-verify="grade">
                </div>
            </div>
            <div class="layui-form-item">
                <label class="layui-form-label"><span class="custom-font-color-red">*&nbsp;</span>选择宿舍：</label>
                <div class="layui-input-block custom_input_width">
                    <input type="hidden" id="dormitoryId" value="${dormitoryId}"/>
                    <select name="dormitory" id="dormitory" lay-verify="dormitory">
                        <option value="" selected="selected"></option>
                    </select>
                </div>
            </div>
            <div class="layui-form-item layui-form-text">
                <label class="layui-form-label">备注：</label>
                <div class="layui-input-block custom_input_width">
                    <textarea name="remark" id="remark" placeholder="请输入备注" class="layui-textarea">${student.remark}</textarea>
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

