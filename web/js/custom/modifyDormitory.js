var layer, table, form;
layui.use(['layer', 'laydate', 'table', 'form'], function () {
    layer = layui.layer;
    laydate = layui.laydate;
    table = layui.table;
    form = layui.form;

    //自定义验证规则
    form.verify({
        deptId: function (value) {
            if (value == '') {
                return '请填写宿舍编号';
            }
        },
        deptName: function (value) {
            if (value == '') {
                return '请填写宿舍名称';
            }
        }
    });
    //监听提交
    form.on('submit(form)', function (data) {
        var param = data.field;
        // {"deptId":"111","deptName":"3222","remark":"333"}
        updateDormitory(param);
        return false;
    });
});

function updateDormitory(param) {
    $.ajax({
        type: "POST",
        url: "/DormitoryController.do?action=update&dormitoryId="+param.dormitoryId+"&dormitoryName="+param.dormitoryName+"&remark="+param.remark,
        contentType: "application/json",
        sync: true,
        //data: JSON.stringify(param),
        dataType: "json",
        success: function (result) {
            console.log(result)
            if (result.code == 200) {
                // 弹出提示
                layer.msg('更新宿舍成功！', {anim: 3, icon: 6, time: 2000, shade: 0.1},function () {
                    location.href="/DormitoryController.do?action=listpage";
                });
                setTimeout(function () {
                    // 关闭自身窗口
                    var index = parent.layer.getFrameIndex(window.name); //先得到当前iframe层的索引
                    parent.layer.close(index); //再执行关闭
                    // 刷新父窗口
                    parent.layui.table.reload('deptTable');//重新加载父页面中的数据表格
                }, 1000);
            } else {
                layer.msg(result.msg, {icon: 2, offset: '100px', time: 2000});
            }
        }
    });
}


/* 监测学号输入框，判断该是否已经录入 */
function checkDoemitoryIsExisted() {
    var isModify = $('#isModify').val();
    if (isModify === 'true') {
        return;
    }

    var param = {
        stuId: $('#stuId').val()
    };
    $.ajax({
        type: "POST",
        url: "/dormitory/checkDoemitoryIsExisted",
        //contentType: "application/json",
        sync: true,
        data: param,
        dataType: "json",
        success: function (result) {
            // 该学生已录入
            if (result.data == true) {
                layer.msg('该学生已存在！', {anim: 6, icon: 5, time: 1500, shade: 0.1});
                $('#stuId').val('');
            }
        }
    });
}