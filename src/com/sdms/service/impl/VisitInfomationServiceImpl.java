package com.sdms.service.impl;

import com.sdms.dao.VisitInfomationDao;
import com.sdms.dao.impl.VisitInfomationDaoImpl;
import com.sdms.pojo.VisitInfomation;
import com.sdms.service.VisitInfomationService;

import java.util.List;

public class VisitInfomationServiceImpl implements VisitInfomationService {

    VisitInfomationDao visitInfomationDao=new VisitInfomationDaoImpl();

    @Override
    public long totalCount(String stuName, Long dormitoryId) {
        return visitInfomationDao.totalCount(stuName,dormitoryId);
    }

    @Override
    public List<VisitInfomation> list(String stuName, Long dormitoryId, long pageIndex, long pageSize) {
        return visitInfomationDao.list(stuName,dormitoryId,pageIndex,pageSize);
    }
}
