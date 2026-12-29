package com.sdms.pojo;


public class Dormitory {

  private String dormitoryId;
  private String dormitoryName;
  private String remark;

  public Dormitory(String dormitoryId, String dormitoryName, String remark) {
    this.dormitoryId = dormitoryId;
    this.dormitoryName = dormitoryName;
    this.remark = remark;
  }

  public Dormitory() {
  }

  public String getDormitoryId() {
    return dormitoryId;
  }

  public void setDormitoryId(String dormitoryId) {
    this.dormitoryId = dormitoryId;
  }


  public String getDormitoryName() {
    return dormitoryName;
  }

  public void setDormitoryName(String dormitoryName) {
    this.dormitoryName = dormitoryName;
  }


  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

}
