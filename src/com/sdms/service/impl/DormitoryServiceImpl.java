package com.sdms.service.impl;

import com.sdms.dao.DormitoryDao;
import com.sdms.dao.impl.DormitoryDaoImpl;
import com.sdms.pojo.Dormitory;
import com.sdms.service.DormitoryService;

import java.util.List;

public class DormitoryServiceImpl implements DormitoryService {

    DormitoryDao dormitoryDao=new DormitoryDaoImpl();

    @Override
    public List<Dormitory> list() {
        return dormitoryDao.list();
    }

    @Override
    public Dormitory findById(String dormitoryId) {
        return dormitoryDao.findById(dormitoryId);
    }

    @Override
    public long totalCount(String dormitoryName) {
        return dormitoryDao.totalCount(dormitoryName);
    }

    @Override
    public List<Dormitory> list(String dormitoryName, long pageIndex, long pageSize) {
        return dormitoryDao.list(dormitoryName,pageIndex,pageSize);
    }

    @Override
    public int add(Dormitory dormitory) {
        return dormitoryDao.add(dormitory);
    }

    @Override
    public int update(Dormitory dormitory) {
        return dormitoryDao.update(dormitory);
    }

    @Override
    public int deleteById(String dormitoryId) {
        return dormitoryDao.deleteById(dormitoryId);
    }
}
