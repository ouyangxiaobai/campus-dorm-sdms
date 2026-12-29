package com.sdms.dao;

import com.sdms.pojo.TempRecord;

import java.util.List;

public interface TempRecordDao {

    int addTempRecord(TempRecord tempRecord);

    List<TempRecord> findTempRecordsByStuId(String stuId);
}
