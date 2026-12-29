package com.sdms.service.impl;

import com.sdms.dao.TempRecordDao;
import com.sdms.dao.impl.TempRecordDaoImpl;
import com.sdms.pojo.TempRecord;
import com.sdms.service.TempRecordService;

import java.util.List;

public class TempRecordServiceImpl implements TempRecordService {

    TempRecordDao tempRecordDao=new TempRecordDaoImpl();

    @Override
    public int addTempRecord(TempRecord tempRecord) {
        return tempRecordDao.addTempRecord(tempRecord);
    }

    @Override
    public List<TempRecord> findTempRecordsByStuId(String stuId) {
        return tempRecordDao.findTempRecordsByStuId(stuId);
    }
}
