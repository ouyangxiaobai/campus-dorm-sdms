package com.sdms.pojo;

import java.sql.Date;

public class VisitRecord {

  private long id;
  private String stuId;
  private String stuTemp;
  private long dormitoryId;
  private Date recordDate;

  public VisitRecord() {
  }

  public VisitRecord(String stuId, String stuTemp, long dormitoryId, Date recordDate) {
    this.stuId = stuId;
    this.stuTemp = stuTemp;
    this.dormitoryId = dormitoryId;
    this.recordDate = recordDate;
  }

  public long getId() {
    return id;
  }

  public void setId(long id) {
    this.id = id;
  }


  public String getStuId() {
    return stuId;
  }

  public void setStuId(String stuId) {
    this.stuId = stuId;
  }


  public String getStuTemp() {
    return stuTemp;
  }

  public void setStuTemp(String stuTemp) {
    this.stuTemp = stuTemp;
  }


  public long getDormitoryId() {
    return dormitoryId;
  }

  public void setDormitoryId(long dormitoryId) {
    this.dormitoryId = dormitoryId;
  }


  public Date getRecordDate() {
    return recordDate;
  }

  public void setRecordDate(Date recordDate) {
    this.recordDate = recordDate;
  }

}
