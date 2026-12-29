package com.sdms.utils;

/**
 * 工具类
 */
public class ResultCommon {

    private int code; //状态
    private String msg; //消息
    private Object data; //数据体

    public ResultCommon() {
    }

    public ResultCommon(int code, String msg, Object data) {
        this.code = code;
        this.msg = msg;
        this.data = data;
    }

    public int getCode() {
        return code;
    }

    public void setCode(int code) {
        this.code = code;
    }

    public String getMsg() {
        return msg;
    }

    public void setMsg(String msg) {
        this.msg = msg;
    }

    public Object getData() {
        return data;
    }

    public void setData(Object data) {
        this.data = data;
    }
}
