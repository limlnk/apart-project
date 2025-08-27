package com.apartinfo.apart.service;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.StringReader;
import java.math.BigDecimal;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.text.DecimalFormat;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;

import org.json.JSONArray;
import org.json.JSONObject;
import org.springframework.dao.DuplicateKeyException;
import org.springframework.ui.Model;
import org.w3c.dom.Document;
import org.w3c.dom.NodeList;
import org.w3c.dom.Node;
import org.w3c.dom.Element;
import org.xml.sax.InputSource;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartDto;
import com.apartinfo.apart.dto.ApartOrderDto;
import com.apartinfo.apart.dto.ItemDto;
import com.fasterxml.jackson.databind.ObjectMapper;

import jakarta.servlet.http.HttpServletRequest;

public class ApartHomeService implements ApartServiceInter {

	private ApartIDao apartIDao;

	public ApartHomeService(ApartIDao apartIDao) {
		this.apartIDao = apartIDao;
	}

	@Override
	public void execute(Model model) {
		System.out.println("ApartHomeService()");

		
	}
	
	/*
	 * //가격이 높은 아파트트 검색하는 구문 private void getApart() {
	 * apartIDao.apart_high_price_limit_8(); apartIDao.apart_order_many_limit_8();
	 * 
	 * }
	 */
	
}