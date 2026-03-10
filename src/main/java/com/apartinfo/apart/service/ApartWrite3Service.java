package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.springframework.dao.DuplicateKeyException;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Element;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartOrderDto;

public class ApartWrite3Service implements ApartServiceInter {

	private ApartIDao apartIDao;
	
	public ApartWrite3Service(ApartIDao apartIDao) {
		this.apartIDao = apartIDao;
	}
	
			
	@Override
	public void execute(Model model) {
		// TODO Auto-generated method stub
		
	}

}