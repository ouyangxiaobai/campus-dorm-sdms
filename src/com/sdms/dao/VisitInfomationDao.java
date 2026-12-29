package com.sdms.dao;

import com.sdms.pojo.TempInformation;
import com.sdms.pojo.VisitInfomation;

import java.util.List;

public interface VisitInfomationDao {

    /**
     * 查询条数
     * @param stuName
     * @param dormitoryId
     * @return
     */
    long totalCount(String stuName,Long dormitoryId);


    /**
     * 查询每页的数据
     * @param stuName
     * @param pageIndex
     * @param pageSize
     * @return
     */
    List<VisitInfomation> list(String stuName,Long dormitoryId, long pageIndex, long pageSize);
}
