package com.heramb.controller;

import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

import com.heramb.dao.CreditDao;
import com.heramb.dao.CreditInfo;
import com.heramb.dao.ExchangeDao;
import com.heramb.dao.RatingDao;
import com.heramb.dao.SkillDao;
import com.heramb.dao.UserDao;
import com.heramb.model.Credit;
import com.heramb.model.Exchange;
import com.heramb.model.Rating;
import com.heramb.model.Skill;
import com.heramb.model.User;
@Controller
public class AdminController {

	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	UserDao userDao = context.getBean("userDao", UserDao.class);
	SkillDao skillDao = context.getBean("skillDao", SkillDao.class);
	ExchangeDao exchangeDao = context.getBean("exchangeDao", ExchangeDao.class);
	RatingDao ratingDao = context.getBean("ratingDao", RatingDao.class);
	CreditDao creditDao = context.getBean("creditDao", CreditDao.class);
	
	@RequestMapping("/")
	public String init() {
		return "index";
	}

	@RequestMapping("/index")
	public String home() {
		return "index";
	}
	
	@RequestMapping("/howitwork")
	public String howItWork() {
		return "howitworks";
	}
	
	@RequestMapping("/adminDashboard")
	public String adminDashboard(HttpServletRequest request, Model model, HttpSession session) {
	    Boolean isAdmin = (Boolean) session.getAttribute("adminLoggedIn");
	    if (isAdmin == null || !isAdmin) {
	        return "redirect:/adminLogin";
	    }

	    List<User> users = userDao.getAllUsers();
	    List<Skill> skills = skillDao.getSkillsByAvailability(true);
	    List<Exchange> exchanges = exchangeDao.getAllExchanges();
	    List<Rating> ratings = ratingDao.getAllRatings();

	    List<CreditInfo> creditInfos = new ArrayList<CreditInfo>();

	    for (User user : users) {
	        Credit credit = creditDao.getCreditByUserId(user.getId());
	        if (credit != null) {
	            int exchangesCount = exchangeDao.getExchangesCountByUserId(user.getId());
	            int avgPerExchange = (exchangesCount > 0) ? credit.getEarned() / exchangesCount : 0;

	            CreditInfo info = new CreditInfo();
	            info.setUser(user);
	            info.setCredit(credit);
	            info.setAvgPerExchange(avgPerExchange);

	            creditInfos.add(info);
	        }
	    }

	    model.addAttribute("users", users);
	    model.addAttribute("skills", skills);
	    model.addAttribute("exchanges", exchanges);
	    model.addAttribute("ratings", ratings);
	    model.addAttribute("creditInfos", creditInfos);

	    return "adminDashboard";
	}
	
	@RequestMapping("/error")
	public String error() {
		return "error";
	}
	
	@RequestMapping("/login")
	public String login() {
		return "login";
	}
	
	@RequestMapping("/registration")
	public String registration() {
		return "registration";
	}
	
	@RequestMapping("/community")
	public String community() {
		return "community";
	}
	
	@RequestMapping("/exploreSkills")
	public String exploreSkills() {
		return "exploreskills";
	}
	
	@RequestMapping("/about")
	public String about() {
		return "about";
	}
	
	@RequestMapping(path = "/AdminLogin", method = RequestMethod.POST)
	public String adminLogin(HttpServletRequest request) {
		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email.equals("admin@gmail.com") && password.equals("admin123")) {
			request.getSession().setAttribute("adminLoggedIn", true);
			request.getSession().setAttribute("adminName", "Admin");

			return "redirect:/adminDashboard";
		} else {
			return "error";
		}
	}
	
	@RequestMapping("/logout")
	public String logout(HttpServletRequest request) {
	    request.getSession().invalidate();
	    return "redirect:/login";
	}

}
