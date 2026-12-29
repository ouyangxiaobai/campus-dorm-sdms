package com.sdms.pojo;


public class Major {

  private String majorId;
  private String deptId;
  private String deptName; //扩展字段
  private String majorName;
  private String remark;

  public Major() {
  }

  public Major(String majorId, String deptId, String majorName, String remark) {
    this.majorId = majorId;
    this.deptId = deptId;
    this.majorName = majorName;
    this.remark = remark;
  }

  public String getDeptName() {
    return deptName;
  }

  public void setDeptName(String deptName) {
    this.deptName = deptName;
  }

  public String getMajorId() {
    return majorId;
  }

  public void setMajorId(String majorId) {
    this.majorId = majorId;
  }


  public String getDeptId() {
    return deptId;
  }

  public void setDeptId(String deptId) {
    this.deptId = deptId;
  }


  public String getMajorName() {
    return majorName;
  }

  public void setMajorName(String majorName) {
    this.majorName = majorName;
  }


  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

}
