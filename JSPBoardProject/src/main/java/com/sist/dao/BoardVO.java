package com.sist.dao;
import java.util.*;

import lombok.Data;

@Data
public class BoardVO {
	private int no,hit;
	private Date regdate;
	private String name,subject,contend,pwd;
}
