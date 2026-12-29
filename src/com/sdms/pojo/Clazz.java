package com.sdms.pojo;


public class Clazz {

  private String clazzId;
  private String majorId;
  private String majorName; //扩展字段
  private String clazzName;
  private String remark;


  public Clazz() {
  }

  public Clazz(String clazzId, String majorId, String clazzName, String remark) {
    this.clazzId = clazzId;
    this.majorId = majorId;
    this.clazzName = clazzName;
    this.remark = remark;
  }

  public String getMajorName() {
    return majorName;
  }

  public void setMajorName(String majorName) {
    this.majorName = majorName;
  }

  public String getClazzId() {
    return clazzId;
  }

  public void setClazzId(String clazzId) {
    this.clazzId = clazzId;
  }


  public String getMajorId() {
    return majorId;
  }

  public void setMajorId(String majorId) {
    this.majorId = majorId;
  }


  public String getClazzName() {
    return clazzName;
  }

  public void setClazzName(String clazzName) {
    this.clazzName = clazzName;
  }


  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

}
