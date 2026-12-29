package com.sdms.dao.impl;

import com.sdms.dao.TempInformationDao;
import com.sdms.pojo.TempInformation;
import com.sdms.utils.DBUtil;

import java.util.List;

public class TempInformationDaoImpl implements TempInformationDao {

    @Override
    public long totalCount(String stuName, String minTemp, String maxTemp) {
        String sql = "SELECT\n" +
                "\tCOUNT(temp_record.stu_id)\n" +
                "FROM\n" +
                "\tstudent\n" +
                "INNER JOIN dormitory ON student.dormitory_id = dormitory.dormitory_id\n" +
                "INNER JOIN temp_record ON student.stu_id = temp_record.stu_id\n" +
                "INNER JOIN clazz ON clazz.clazz_id=student.clazz_id\n" +
                "INNER JOIN major ON clazz.major_id = major.major_id\n" +
                "INNER JOIN department ON department.dept_id = major.dept_id where 1=1";
        StringBuilder sb = new StringBuilder(sql);
        if(stuName!=null && !"".equals(stuName)){
            sb.append(" and student.stu_name like '%"+stuName+"%'");
        }
        if(minTemp!=null && !"".equals(minTemp)){
            sb.append(" and temp_record.stu_temp>="+minTemp);
        }
        if(maxTemp!=null && !"".equals(maxTemp)){
            sb.append(" and temp_record.stu_temp<="+maxTemp);
        }
        System.out.println(sb.toString());
        return DBUtil.queryCount(sb.toString());
    }

    @Override
    public List<TempInformation> list(String stuName,String minTemp,String maxTemp,long pageIndex,long pageSize) {

        String sql = "SELECT\n" +
                "\tstudent.stu_id,student.stu_name,department.dept_name,major.major_name,clazz.clazz_name,\n" +
                "dormitory.dormitory_name,temp_record.stu_temp\n" +
                "  ,temp_record.record_date\n" +
                "FROM\n" +
                "\tstudent\n" +
                "INNER JOIN dormitory ON student.dormitory_id = dormitory.dormitory_id\n" +
                "INNER JOIN temp_record ON student.stu_id = temp_record.stu_id\n" +
                "INNER JOIN clazz ON clazz.clazz_id=student.clazz_id\n" +
                "INNER JOIN major ON clazz.major_id = major.major_id\n" +
                "INNER JOIN department ON department.dept_id = major.dept_id where 1=1";

        StringBuilder sb = new StringBuilder(sql);
        if(stuName!=null && !"".equals(stuName)){
            sb.append(" and student.stu_name like '%"+stuName+"%'");
        }
        if(minTemp!=null && !"".equals(minTemp)){
            sb.append(" and temp_record.stu_temp>="+minTemp);
        }
        if(maxTemp!=null && !"".equals(maxTemp)){
            sb.append(" and temp_record.stu_temp<="+maxTemp);
        }
        sb.append(" limit ?,?");
        return DBUtil.commonQuery(TempInformation.class, sb.toString(),(pageIndex-1)*pageSize,pageSize);
    }

}
