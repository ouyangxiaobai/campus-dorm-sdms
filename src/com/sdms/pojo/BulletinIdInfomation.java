package com.sdms.pojo;

public class BulletinIdInfomation extends Bulletin {

    private String userName;

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    @Override
    public String toString() {
        return "bulletinIdInfomation{" +
                "userName='" + userName + '\'' +
                '}';
    }
}
