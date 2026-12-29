package com.sdms.pojo;


import java.sql.Date;

public class Student {

  private String stuId;
  private String stuName;
  private String sex;
  private String birthplace;
  private java.sql.Date birthday;
  private String phoneNumber;
  private String kinsfolkName;
  private String kinsfolkPhoneNumber;
  private String dormitoryId;
  private String clazzId;
  private String grade;
  private String remark;
  private long gmtCreate;
  private long gmtModify;


  public Student(String stuId, String stuName, String sex, String birthplace, Date birthday, String phoneNumber, String kinsfolkName, String kinsfolkPhoneNumber, String dormitoryId, String clazzId, String grade, String remark, long gmtCreate, long gmtModify) {
    this.stuId = stuId;
    this.stuName = stuName;
    this.sex = sex;
    this.birthplace = birthplace;
    this.birthday = birthday;
    this.phoneNumber = phoneNumber;
    this.kinsfolkName = kinsfolkName;
    this.kinsfolkPhoneNumber = kinsfolkPhoneNumber;
    this.dormitoryId = dormitoryId;
    this.clazzId = clazzId;
    this.grade = grade;
    this.remark = remark;
    this.gmtCreate = gmtCreate;
    this.gmtModify = gmtModify;
  }

  public Student() {
  }

  //扩展字段
  private String deptName;
  private String majorName;
  private String clazzName;
  private String dormitoryName;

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


  public String getSex() {
    return sex;
  }

  public void setSex(String sex) {
    this.sex = sex;
  }


  public String getBirthplace() {
    return birthplace;
  }

  public void setBirthplace(String birthplace) {
    this.birthplace = birthplace;
  }


  public java.sql.Date getBirthday() {
    return birthday;
  }

  public void setBirthday(java.sql.Date birthday) {
    this.birthday = birthday;
  }


  public String getPhoneNumber() {
    return phoneNumber;
  }

  public void setPhoneNumber(String phoneNumber) {
    this.phoneNumber = phoneNumber;
  }


  public String getKinsfolkName() {
    return kinsfolkName;
  }

  public void setKinsfolkName(String kinsfolkName) {
    this.kinsfolkName = kinsfolkName;
  }


  public String getKinsfolkPhoneNumber() {
    return kinsfolkPhoneNumber;
  }

  public void setKinsfolkPhoneNumber(String kinsfolkPhoneNumber) {
    this.kinsfolkPhoneNumber = kinsfolkPhoneNumber;
  }


  public String getDormitoryId() {
    return dormitoryId;
  }

  public void setDormitoryId(String dormitoryId) {
    this.dormitoryId = dormitoryId;
  }


  public String getClazzId() {
    return clazzId;
  }

  public void setClazzId(String clazzId) {
    this.clazzId = clazzId;
  }


  public String getGrade() {
    return grade;
  }

  public void setGrade(String grade) {
    this.grade = grade;
  }


  public String getRemark() {
    return remark;
  }

  public void setRemark(String remark) {
    this.remark = remark;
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
