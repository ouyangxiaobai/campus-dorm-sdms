package com.sdms.controller;

import com.sdms.pojo.TempInformation;
import com.sdms.pojo.VisitInfomation;
import com.sdms.service.VisitInfomationService;
import com.sdms.service.impl.VisitInfomationServiceImpl;
import com.sdms.utils.PageUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/VisitInfomationController.do")
public class VisitInfomationController extends BaseServlet{

    VisitInfomationService visitInfomationService=new VisitInfomationServiceImpl();

    /**
     * 分页查询
     * @param request
     * @param response
     * @throws ServletException
     * @throws IOException
     */
    public void list(HttpServletRequest request, HttpServletResponse response)throws ServletException, IOException {
        String stuName = request.getParameter("stuName"); //条件1
        String dormitoryId = request.getParameter("dormitoryId"); //条件2 下拉框
        if(dormitoryId==null||"".equals(dormitoryId)){
            dormitoryId="-1";//请选择
        }
        String pageIndex = request.getParameter("pageIndex"); //条件3  当前页码
        if(pageIndex==null||"".equals(pageIndex)){
            pageIndex="1";//默认值
        }
        String pageSize = request.getParameter("pageSize"); //条件5   页面大小
        if(pageSize==null||"".equals(pageSize)){
            pageSize="5";//默认值
        }
        //条数
        long totalCount = visitInfomationService.totalCount(stuName, Long.valueOf(dormitoryId));
        //每页数据
        List<VisitInfomation> visitInfomationList = visitInfomationService.list(stuName,Long.valueOf(dormitoryId), Long.valueOf(pageIndex), Long.valueOf(pageSize));
        //封装一个分页的工具类
        PageUtil<VisitInfomation> pageUtil=new PageUtil<VisitInfomation>(Long.valueOf(pageIndex), Long.valueOf(pageSize),totalCount,visitInfomationList);
        //存值转发
        request.setAttribute("pageUtil",pageUtil);
        request.setAttribute("stuName",stuName); //回显搜素条件
        request.setAttribute("dormitoryId",dormitoryId); //回显搜素条件
        request.getRequestDispatcher("viewVisitRecordInfo.jsp").forward(request,response);
    }
}
