package com.sdms.service;

import com.sdms.pojo.TempRecord;

import java.util.List;

public interface TempRecordService {

    int addTempRecord(TempRecord tempRecord);

    List<TempRecord> findTempRecordsByStuId(String stuId);
}
