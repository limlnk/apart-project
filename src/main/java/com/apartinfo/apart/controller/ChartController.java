package com.apartinfo.apart.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.stereotype.Repository;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import com.apartinfo.apart.dao.ApartIDao;
import com.apartinfo.apart.dto.ApartFlatDto;
import com.apartinfo.apart.service.ApartDetailService;
import com.apartinfo.apart.service.ApartServiceInter;
import com.apartinfo.apart.service.ApartZoomService;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class ChartController {

	@Autowired
	private ApartIDao apartIDao;

	private ApartServiceInter apartServiceInter;

	public ChartController(ApartIDao apartIDao) {
		this.apartIDao=apartIDao;
	}
	
}