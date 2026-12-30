package com.sist.vo;

import java.sql.Date;

import lombok.Data;

/*
 * 
GOODS_NO          NUMBER(38)     
GOODS_CODE        VARCHAR2(4000) 
GOODS_NAME        VARCHAR2(4000) 
GOODS_PRICE       VARCHAR2(26)   
GOODS_DISCOUNT    NUMBER(38)     
POSTER_URL        VARCHAR2(256)  
SUBPOSTER_URL     VARCHAR2(128)  
BRAND_NO          NUMBER(38)     
CATEGORY_NO       NUMBER(38)     
HIT               NUMBER(38)     
CREATED_AT        DATE           
   

 */
@Data
public class ProductVO {
   private int goods_no,goods_discount,brand_no,category_no,hit;
   private Date created_at;
   private String goods_code,goods_name,goods_price,poster_url,subposter_url;
}