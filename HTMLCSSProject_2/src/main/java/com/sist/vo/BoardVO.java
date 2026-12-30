package com.sist.vo;
/*
 *   브라우저에 출력할 데이터를 모아서 전송할 목적 => 한개의 게시물 
 *   
 *      NO         NUMBER         
		NAME       VARCHAR2(51)   
		SUBJECT    VARCHAR2(4000) 
		CONTENT    CLOB           
		PWD        VARCHAR2(10)   
		REGDATE    DATE           
		HIT        NUMBER   
		
		HTML  ======= 오라클 
		         X
		HTML  ===== 자바 ===== 오라클 
		        O         O 
		                        NodeJS      SQL
		HTML  ==== 자바스크립트 ==== 자바  ==== 오라클 
		                               데이터
		                     JSON    
		                     | Jquery / Vue / React       
 */
import java.util.*;

import lombok.Data;


@Data
public class BoardVO {
   private int no,hit;
   private String name,subject,content,pwd;
   private Date regdate;
}
