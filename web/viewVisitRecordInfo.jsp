<%@ taglib prefix="th" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN"
"http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <title>体温登记检索</title>
    <link href="/bootstrap/css/bootstrap.css" rel="stylesheet" type="text/css">
    <link href="/layui/css/layui.css" rel="stylesheet" type="text/css">
    <link href="/css/style.css" rel="stylesheet" type="text/css">
    <script type="text/javascript" src="/js/jquery.js"></script>
    <script src="/bootstrap/js/bootstrap.js" type="text/javascript"></script>
    <script src="/layui/layui.js" type="text/javascript"></script>
    <%--    <script src="/js/custom/viewTempRecordInfo.js"></script>--%>
    <link id="layuicss-layer" rel="stylesheet"
          href="http://localhost:8080/layui/css/modules/layer/default/layer.css?v=3.1.1" media="all">
    <link id="layuicss-laydate" rel="stylesheet"
          href="http://localhost:8080/layui/css/modules/laydate/default/laydate.css?v=5.0.9" media="all">
</head>

<body style="">
<div class="place">
    <span>位置：</span>
    <ul class="placeul">
        <li><a href="#">首页</a></li>
        <li><a href="#">信息检索</a></li>
        <li><a href="#">来访登记检索</a></li>
    </ul>
</div>

<div class="rightinfo">
    <div class="tools">
        <form class="form-inline" action="/VisitInfomationController.do?action=list&pageIndex=1&pageSize=${pageUtil.pageSize}" method="post" id="queryForm">
            <div class="form-group">
                <label for="stuName">学生姓名</label>
                <input type="text" class="form-control stuSearch" name="stuName" value="${stuName}" id="stuName"
                       placeholder="请输入学生姓名">
            </div>
            <div class="form-group">
                <label for="dormitory_id">宿舍</label>
                <select class="form-control stuSearch" id="dormitory_id" name="dormitoryId">
                    <option value="-1">请选择宿舍</option>
                </select>
            </div>
            <div class="form-group text-right">
                <button type="submit" class="btn btn-primary">查询</button>
            </div>
        </form>
    </div>

    <!--表格头部-->
    <script type="text/html" id="tablebar"></script>
    <!--layui数据表格-->
    <table id="tempRecordTableId" lay-filter="tempRecordTableFilter"></table>
    <div class="layui-form layui-border-box layui-table-view" lay-filter="LAY-table-1" lay-id="tempRecordTable"
         style=" ">
        <div class="layui-table-tool">
            <div class="layui-table-tool-temp"></div>
            <div class="layui-table-tool-self">
                <div class="layui-inline" title="筛选列" lay-event="LAYTABLE_COLS"><i
                        class="layui-icon layui-icon-cols"></i></div>
                <div class="layui-inline" title="导出" lay-event="LAYTABLE_EXPORT"><i
                        class="layui-icon layui-icon-export"></i></div>
                <div class="layui-inline" title="打印" lay-event="LAYTABLE_PRINT"><i
                        class="layui-icon layui-icon-print"></i></div>
            </div>
        </div>
        <div class="layui-table-box">
            <div class="layui-table-header">
                <table cellspacing="0" cellpadding="0" border="0" class="layui-table">
                    <thead>
                    <tr>
                        <th data-field="0" data-key="1-0-0" data-unresize="true" class=" layui-table-col-special">
                            <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers"><span>序号</span>
                            </div>
                        </th>
                        <th data-field="stuId" data-key="1-0-1" data-minwidth="100" class="">
                            <div class="layui-table-cell laytable-cell-1-0-1" align="center"><span>学号</span></div>
                        </th>
                        <th data-field="stuName" data-key="1-0-2" data-minwidth="100" class="">
                            <div class="layui-table-cell laytable-cell-1-0-2" align="center"><span>学生姓名</span></div>
                        </th>
                        <th data-field="deptName" data-key="1-0-3" data-minwidth="150" class="">
                            <div class="layui-table-cell laytable-cell-1-0-3" align="center"><span>院系</span></div>
                        </th>
                        <th data-field="majorName" data-key="1-0-4" data-minwidth="150" class="">
                            <div class="layui-table-cell laytable-cell-1-0-4" align="center"><span>专业</span></div>
                        </th>
                        <th data-field="clazzName" data-key="1-0-5" data-minwidth="150" class="">
                            <div class="layui-table-cell laytable-cell-1-0-5" align="center"><span>班级</span></div>
                        </th>
                        <th data-field="dormitoryName" data-key="1-0-6" data-minwidth="150" class="">
                            <div class="layui-table-cell laytable-cell-1-0-6" align="center"><span>访问宿舍</span></div>
                        </th>
                        <th data-field="stuTemp" data-key="1-0-7" data-minwidth="80" class="">
                            <div class="layui-table-cell laytable-cell-1-0-7" align="center"><span>体温</span></div>
                        </th>
                        <th data-field="recordDate" data-key="1-0-8" data-minwidth="180" class="">
                            <div class="layui-table-cell laytable-cell-1-0-8" align="center"><span>登记时间</span></div>
                        </th>
                    </tr>
                    </thead>
                </table>
            </div>
            <div class="layui-table-body layui-table-main">
                <table cellspacing="0" cellpadding="0" border="0" class="layui-table">
                    <tbody>
                    <th:forEach items="${pageUtil.datas}" var="visit" varStatus="sta">
                        <tr data-index="0" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">${sta.index+1}</div>
                            </td>
                            <td data-field="stuId" data-key="1-0-1" align="center" data-minwidth="100" class="">
                                <div class="layui-table-cell laytable-cell-1-0-1">${visit.stuId}</div>
                            </td>
                            <td data-field="stuName" data-key="1-0-2" align="center" data-minwidth="100" class="">
                                <div class="layui-table-cell laytable-cell-1-0-2">${visit.stuName}</div>
                            </td>
                            <td data-field="deptName" data-key="1-0-3" align="center" data-minwidth="150" class="">
                                <div class="layui-table-cell laytable-cell-1-0-3">${visit.deptName}</div>
                            </td>
                            <td data-field="majorName" data-key="1-0-4" align="center" data-minwidth="150" class="">
                                <div class="layui-table-cell laytable-cell-1-0-4">${visit.majorName}</div>
                            </td>
                            <td data-field="clazzName" data-key="1-0-5" align="center" data-minwidth="150" class="">
                                <div class="layui-table-cell laytable-cell-1-0-5">${visit.clazzName}</div>
                            </td>
                            <td data-field="dormitoryName" data-key="1-0-6" align="center" data-minwidth="150" class="">
                                <div class="layui-table-cell laytable-cell-1-0-6">${visit.dormitoryName}</div>
                            </td>
                            <td data-field="stuTemp" data-key="1-0-7" align="center" data-minwidth="80" class="">
                                <div class="layui-table-cell laytable-cell-1-0-7">${visit.stuTemp}</div>
                            </td>
                            <td data-field="recordDate" data-key="1-0-8" align="center" data-minwidth="180" class="">
                                <div class="layui-table-cell laytable-cell-1-0-8">${visit.recordDate}</div>
                            </td>
                        </tr>
                    </th:forEach>
                    </tbody>
                </table>
            </div>
            <div class="layui-table-fixed layui-table-fixed-l">
                <div class="layui-table-header">
                    <table cellspacing="0" cellpadding="0" border="0" class="layui-table">
                        <thead>
                        <tr>
                            <th data-field="0" data-key="1-0-0" data-unresize="true" class=" layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers"><span>序号</span>
                                </div>
                            </th>
                        </tr>
                        </thead>
                    </table>
                </div>
                <div class="layui-table-body" style="height: 307px;">
                    <table cellspacing="0" cellpadding="0" border="0" class="layui-table">
                        <tbody>
                        <tr data-index="0" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">1</div>
                            </td>
                        </tr>
                        <tr data-index="1" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">2</div>
                            </td>
                        </tr>
                        <tr data-index="2" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">3</div>
                            </td>
                        </tr>
                        <tr data-index="3" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">4</div>
                            </td>
                        </tr>
                        <tr data-index="4" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">5</div>
                            </td>
                        </tr>
                        <tr data-index="5" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">6</div>
                            </td>
                        </tr>
                        <tr data-index="6" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">7</div>
                            </td>
                        </tr>
                        <tr data-index="7" class="">
                            <td data-field="0" data-key="1-0-0" class="layui-table-col-special">
                                <div class="layui-table-cell laytable-cell-1-0-0 laytable-cell-numbers">8</div>
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
        <div class="layui-table-page">
            <div id="layui-table-page1">
                <div class="layui-box layui-laypage layui-laypage-default" id="layui-laypage-1">

                    <!--上一页按钮-->
                    <a href="javascript:gopage(${pageUtil.pageIndex-1},${pageUtil.pageCount},${pageUtil.pageSize});" class="layui-laypage-prev" data-page="0"><i
                            class="layui-icon"></i></a>

                    <c:forEach begin="${pageUtil.startNum}" end="${pageUtil.endNum}" var="num">
                        <c:if test="${pageUtil.pageIndex==num}">
                            <span class="layui-laypage-curr"><em class="layui-laypage-em"></em><em>${num}</em></span>
                        </c:if>
                        <c:if test="${pageUtil.pageIndex!=num}">
                            <a href="javascript:gopage(${num},${pageUtil.pageCount},${pageUtil.pageSize});"><span class="layui-laypage-count"><em class="layui-laypage-em"></em><em>${num}</em></span></a>
                        </c:if>
                    </c:forEach>

                    <!--下一页按钮-->
                    <a href="javascript:gopage(${pageUtil.pageIndex+1},${pageUtil.pageCount},${pageUtil.pageSize});" class="layui-laypage-next"
                       data-page="2"><i class="layui-icon"></i></a>

                    <span class="layui-laypage-skip">到第

                        <input type="text" min="1" value="${pageUtil.pageIndex}" id="numpage" class="layui-input">页<button
                                type="button" onclick="jumpPage(${pageUtil.pageCount},${pageUtil.pageSize});" class="layui-laypage-btn">确定</button></span>

                    <span class="layui-laypage-count">共 ${pageUtil.totalCount} 条</span>
                    <span class="layui-laypage-count">共 ${pageUtil.pageIndex}/${pageUtil.pageCount} 页</span>
                    <span class="layui-laypage-limits">
                    <select lay-ignore="" onchange="changePage(${pageUtil.pageCount});" id="selectPage">
                        <option value="5" ${pageUtil.pageSize==5?'selected':''} >5 条/页</option>
                        <option value="10" ${pageUtil.pageSize==10?'selected':''}>10 条/页</option>
                        <option value="15" ${pageUtil.pageSize==15?'selected':''}>15 条/页</option>
                        <option value="20" ${pageUtil.pageSize==20?'selected':''}>20 条/页</option>
                    </select>
                    </span>
                </div>
            </div>
        </div>
        <style>
            .laytable-cell-1-0-0 {
                width: 145px;
            }

            .laytable-cell-1-0-1 {
                width: 145px;
            }

            .laytable-cell-1-0-2 {
                width: 145px;
            }

            .laytable-cell-1-0-3 {
                width: 145px;
            }

            .laytable-cell-1-0-4 {
                width: 145px;
            }

            .laytable-cell-1-0-5 {
                width: 145px;
            }

            .laytable-cell-1-0-6 {
                width: 145px;
            }

            .laytable-cell-1-0-7 {
                width: 145px;
            }

            .laytable-cell-1-0-8 {
                width: 145px;
            }</style>
    </div>
</div>

<script type="text/javascript">
    $('.tablelist tbody tr:odd').addClass('odd');


    function gopage(pageIndex,pageCount,pageSize) {
        if(pageIndex<=0){
            alert("已经是第一页啦！");
            return;
        }
        if(pageIndex>pageCount){
            alert("已经是最后一页！");
            return;
        }
        //修改action属性
        $("#queryForm").prop("action", "/VisitInfomationController.do?action=list&pageIndex=" + pageIndex+"&pageSize="+pageSize);
        //表单提交 搜素参数也会提交
        $("#queryForm").submit();
    }

    function jumpPage(pageCount,pageSize) {
        var pageIndex= $("#numpage").val();
        if(pageIndex>=1&&pageIndex<=pageCount){
            gopage(pageIndex,pageCount,pageSize);
        }else{
            alert("页码不合法");
        }
    }

    function changePage(pageCount) {
        var pageSize=$("#selectPage").val();
        gopage(1,pageCount,pageSize);
    }

    //异步加载下拉框
    $(function () {
        //页面加载的时候
        $.getJSON("/DormitoryController.do?action=list",function (result) {
            for(var i=0;i<result.length;i++){
                var d=result[i];
                $("#dormitory_id").append("<option value='"+d.dormitoryId+"'>"+d.dormitoryName+"</option>");
            }
            // 下拉框回显---设置value属性 下拉框就会自动回显
            $("#dormitory_id").val(${dormitoryId});
        });
    });

</script>

</body>
</html>

