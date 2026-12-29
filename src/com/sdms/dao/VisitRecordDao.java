package com.sdms.dao;

import com.sdms.pojo.TempRecord;
import com.sdms.pojo.VisitRecord;

import java.util.List;

public interface VisitRecordDao {

    int addVisitRecord(VisitRecord visitRecord);

    List<VisitRecord> findVisitRecordsByStuId(String stuId);

}
