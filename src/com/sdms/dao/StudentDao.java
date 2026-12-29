package com.sdms.dao;

import com.sdms.pojo.Major;
import com.sdms.pojo.Student;

import java.util.List;

public interface StudentDao {

    List<Student> findStudentsByClazzId(String clazzId);

    long totalCount(String stuName);

    List<Student> list(String stuName, long pageIndex, long pageSize);

    int add(Student student);

    Student findById(String stuId);

    int update(Student student);

    int deleteById(String stuId);

    List<Student> findStudentsByDormitoryId(String dormitoryId);
}
