package com.sdms.pojo;

import java.sql.Date;

/**
 * 扩展实体类
 */
public class TempInformation {

    private String stuId;
    private String stuName;
    private String deptName;
    private String majorName;
    private String clazzName;
    private String dormitoryName;
    private String stuTemp;
    private Date recordDate;

    public String getStuId() {
        return stuId;
    }

    public void setStuId(String stuId) {
        this.stuId = stuId;
    }

    public String getStuName() {
        return stuName;
    }

    public void setStuName(String stuName) {
        this.stuName = stuName;
    }

    public String getDeptName() {
        return deptName;
    }

    public void setDeptName(String deptName) {
        this.deptName = deptName;
    }

    public String getMajorName() {
        return majorName;
    }

    public void setMajorName(String majorName) {
        this.majorName = majorName;
    }

    public String getClazzName() {
        return clazzName;
    }

    public void setClazzName(String clazzName) {
        this.clazzName = clazzName;
    }

    public String getDormitoryName() {
        return dormitoryName;
    }

    public void setDormitoryName(String dormitoryName) {
        this.dormitoryName = dormitoryName;
    }

    public String getStuTemp() {
        return stuTemp;
    }

    public void setStuTemp(String stuTemp) {
        this.stuTemp = stuTemp;
    }

    public Date getRecordDate() {
        return recordDate;
    }

    public void setRecordDate(Date recordDate) {
        this.recordDate = recordDate;
    }

    @Override
    public String toString() {
        return "TempInformation{" +
                "stuId=" + stuId +
                ", stuName='" + stuName + '\'' +
                ", deptName='" + deptName + '\'' +
                ", majorName='" + majorName + '\'' +
                ", clazzName='" + clazzName + '\'' +
                ", dormitoryName='" + dormitoryName + '\'' +
                ", stuTemp='" + stuTemp + '\'' +
                ", recordDate='" + recordDate + '\'' +
                '}';
    }
}
