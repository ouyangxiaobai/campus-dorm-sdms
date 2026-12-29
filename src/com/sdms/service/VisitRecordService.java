package com.sdms.service;

import com.sdms.pojo.VisitRecord;

import java.util.List;

public interface VisitRecordService {
    int addVisitRecord(VisitRecord visitRecord);

    List<VisitRecord> findVisitRecordsByStuId(String stuId);

}
