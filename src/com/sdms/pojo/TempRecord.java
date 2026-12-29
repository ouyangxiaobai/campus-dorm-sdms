package com.sdms.pojo;


import java.sql.Date;

public class TempRecord {

  private String stuId;
  private Date recordDate;
  private String stuTemp;
  private String symptom1;
  private String symptom2;

  private long gmtCreate=System.currentTimeMillis();
  private long gmtModify=System.currentTimeMillis();


  public TempRecord() {
  }

  public TempRecord(String stuId, Date recordDate, String stuTemp, String symptom1, String symptom2) {
    this.stuId = stuId;
    this.recordDate = recordDate;
    this.stuTemp = stuTemp;
    this.symptom1 = symptom1;
    this.symptom2 = symptom2;
  }

  public String getStuId() {
    return stuId;
  }

  public void setStuId(String stuId) {
    this.stuId = stuId;
  }


  public Date getRecordDate() {
    return recordDate;
  }

  public void setRecordDate(Date recordDate) {
    this.recordDate = recordDate;
  }


  public String getStuTemp() {
    return stuTemp;
  }

  public void setStuTemp(String stuTemp) {
    this.stuTemp = stuTemp;
  }


  public String getSymptom1() {
    return symptom1;
  }

  public void setSymptom1(String symptom1) {
    this.symptom1 = symptom1;
  }


  public String getSymptom2() {
    return symptom2;
  }

  public void setSymptom2(String symptom2) {
    this.symptom2 = symptom2;
  }


  public long getGmtCreate() {
    return gmtCreate;
  }

  public void setGmtCreate(long gmtCreate) {
    this.gmtCreate = gmtCreate;
  }


  public long getGmtModify() {
    return gmtModify;
  }

  public void setGmtModify(long gmtModify) {
    this.gmtModify = gmtModify;
  }

}
