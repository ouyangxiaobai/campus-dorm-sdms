package com.sdms.service.impl;

import com.sdms.dao.TempInformationDao;
import com.sdms.dao.impl.TempInformationDaoImpl;
import com.sdms.pojo.TempInformation;
import com.sdms.service.TempInformationService;

import java.util.List;

public class TempInformationServiceImpl implements TempInformationService {

    TempInformationDao tempInformationDao=new TempInformationDaoImpl();

    @Override
    public long totalCount(String stuName, String minTemp, String maxTemp) {
        return tempInformationDao.totalCount(stuName,minTemp,maxTemp);
    }

    @Override
    public List<TempInformation> list(String stuName, String minTemp, String maxTemp, long pageIndex, long pageSize) {
        return tempInformationDao.list(stuName,minTemp,maxTemp,pageIndex,pageSize);
    }
}
