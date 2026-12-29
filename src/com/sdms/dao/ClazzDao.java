package com.sdms.dao;

import com.sdms.pojo.Clazz;
import com.sdms.pojo.Major;

import java.util.List;

public interface ClazzDao {

    List<Clazz> findClazzByMajorId(String majorId);

    /**
     * 查询条数
     * @param clazzName
     * @return
     */
    long totalCount(String clazzName);


    /**
     * 查询每页的数据
     * @param clazzName
     * @param pageIndex
     * @param pageSize
     * @return
     */
    List<Clazz> list(String clazzName, long pageIndex, long pageSize);


    int add(Clazz clazz);


    Clazz findById(String clazzId);


    int update(Clazz clazz);


    int deleteById(String clazzId);
}
