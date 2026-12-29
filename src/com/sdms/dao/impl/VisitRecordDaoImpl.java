package com.sdms.dao.impl;

import com.sdms.dao.VisitRecordDao;
import com.sdms.pojo.TempRecord;
import com.sdms.pojo.VisitRecord;
import com.sdms.utils.DBUtil;

import java.util.List;

public class VisitRecordDaoImpl implements VisitRecordDao {

    @Override
    public int addVisitRecord(VisitRecord visitRecord) {
        try {
            DBUtil.commonUpdate("insert into visit_record values (null,?,?,?,?)",
                    visitRecord.getStuId(),
                    visitRecord.getStuTemp(),
                    visitRecord.getDormitoryId(),
                    visitRecord.getRecordDate());
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    @Override
    public List<VisitRecord> findVisitRecordsByStuId(String stuId) {
        return  DBUtil.commonQuery(VisitRecord.class, "select * from visit_record where stu_id=?", stuId);
    }
}
