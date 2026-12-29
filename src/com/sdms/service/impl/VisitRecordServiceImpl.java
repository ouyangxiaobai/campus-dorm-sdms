package com.sdms.service.impl;

import com.sdms.dao.VisitRecordDao;
import com.sdms.dao.impl.VisitRecordDaoImpl;
import com.sdms.pojo.VisitRecord;
import com.sdms.service.VisitRecordService;

import java.util.List;

public class VisitRecordServiceImpl implements VisitRecordService {

    VisitRecordDao visitRecordDao=new VisitRecordDaoImpl();

    @Override
    public int addVisitRecord(VisitRecord visitRecord) {
        return visitRecordDao.addVisitRecord(visitRecord);
    }

    @Override
    public List<VisitRecord> findVisitRecordsByStuId(String stuId) {
        return visitRecordDao.findVisitRecordsByStuId(stuId);
    }
}
