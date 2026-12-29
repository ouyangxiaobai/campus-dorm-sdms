package com.sdms.dao.impl;

import com.sdms.dao.TempRecordDao;
import com.sdms.pojo.Major;
import com.sdms.pojo.TempRecord;
import com.sdms.utils.DBUtil;

import java.util.List;

public class TempRecordDaoImpl implements TempRecordDao {

    @Override
    public int addTempRecord(TempRecord tempRecord) {
        try {
            DBUtil.commonUpdate("insert into temp_record values (?,?,?,?,?,?,?)", tempRecord.getStuId(),
                    tempRecord.getRecordDate(),
                    tempRecord.getStuTemp(),
                    tempRecord.getSymptom1(),
                    tempRecord.getSymptom2(), tempRecord.getGmtCreate(), tempRecord.getGmtModify());
            return 1;
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    @Override
    public List<TempRecord> findTempRecordsByStuId(String stuId) {
      return  DBUtil.commonQuery(TempRecord.class, "select * from temp_record where stu_id=?", stuId);
    }
}
