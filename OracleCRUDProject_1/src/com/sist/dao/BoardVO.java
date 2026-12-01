package com.sist.dao;
import java.util.*;
/*
 *   오라크ㅜㄹ 데이터형
 *   char varchar2 clob -> string
 *   number -> int double
 *   date-> java.util.date
 *   
 *   desc + 테이블명
 */
import lombok.Data;
@Data
public class BoardVO {
private int no,hit;
private String name,subject,content,pwd;
private Date regdate;
}
