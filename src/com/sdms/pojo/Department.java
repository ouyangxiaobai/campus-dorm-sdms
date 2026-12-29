package com.sdms.pojo;


public class Department {

  private String deptId;
  private String deptName;
  private String remark;

  public Department() {
  }

  public Department(String deptId, String deptName, String remark) {
    this.deptId = deptId;
    this.deptName = deptName;
    this.remark = remark;
  }

  public String getDeptId() {
    return deptId;
  }

  public void setDeptId(String deptId) {
    this.deptId = deptId;
  }


  public String getDeptName() {
    return deptName;
  }

  public void setDeptName(String deptName) {
    this.deptName = deptName;
  }


  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
  }

}
