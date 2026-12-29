package com.sdms.service;

import com.sdms.pojo.Dormitory;

import java.util.List;

public interface DormitoryService {
    List<Dormitory> list();

    Dormitory findById(String dormitoryId);

    long totalCount(String dormitoryName);

    List<Dormitory> list(String dormitoryName, long pageIndex, long pageSize);

    int add(Dormitory dormitory);

    int update(Dormitory dormitory);

    int deleteById(String dormitoryId);
}
