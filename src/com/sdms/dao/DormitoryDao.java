package com.sdms.dao;

import com.sdms.pojo.Dormitory;
import com.sdms.pojo.Major;

import java.util.List;

public interface DormitoryDao {

    List<Dormitory> list();

    Dormitory findById(String dormitoryId);

    long totalCount(String dormitoryName);

    List<Dormitory> list(String dormitoryName, long pageIndex, long pageSize);

    int add(Dormitory dormitory);

    int update(Dormitory dormitory);

    int deleteById(String dormitoryId);

}
