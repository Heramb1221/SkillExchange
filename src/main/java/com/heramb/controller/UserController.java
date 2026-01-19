package com.heramb.controller;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

import org.springframework.context.ApplicationContext;
import org.springframework.context.support.ClassPathXmlApplicationContext;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.heramb.dao.CreditDao;
import com.heramb.dao.ExchangeDao;
import com.heramb.dao.RatingDao;
import com.heramb.dao.SkillDao;
import com.heramb.dao.UserDao;
import com.heramb.enums.ExchangeStatus;
import com.heramb.enums.Role;
import com.heramb.enums.Status;
import com.heramb.model.Credit;
import com.heramb.model.Exchange;
import com.heramb.model.Rating;
import com.heramb.model.Skill;
import com.heramb.model.User;

@Controller
public class UserController {
	
	ApplicationContext context = new ClassPathXmlApplicationContext("config.xml");
	UserDao userDao = context.getBean("userDao", UserDao.class);
	SkillDao skillDao = context.getBean("skillDao", SkillDao.class);
	CreditDao creditDao = context.getBean("creditDao", CreditDao.class);
	RatingDao ratingDao = context.getBean("ratingDao", RatingDao.class);
	ExchangeDao exchangeDao = context.getBean("exchangeDao", ExchangeDao.class);
	
	@RequestMapping("/userDashboard")
	public String userDashboard(HttpServletRequest request, Model model, HttpSession session) {
	    try {
	        User loggedInUser = (User) session.getAttribute("loggedInUser");
	        if (loggedInUser == null) return "redirect:/login";

	        Long userId = loggedInUser.getId();

	        List<Exchange> allExchanges = exchangeDao.getExchangesByUserId(userId);
	        int exchangesCount = allExchanges.size();

	        List<Exchange> incomingRequests = new ArrayList<Exchange>();
	        List<Exchange> outgoingRequests = new ArrayList<Exchange>();

	        for (Exchange ex : allExchanges) {
	            if (ex.getToUserId().equals(userId)) {
	                incomingRequests.add(ex);
	            } else if (ex.getFromUserId().equals(userId)) {
	                outgoingRequests.add(ex);
	            }
	        }

	        List<Skill> skillsOffered = skillDao.getSkillsByUserIdAndAvailability(userId, true);
	        List<Skill> skillsWanted = skillDao.getSkillsByUserIdAndAvailability(userId, false);
	        List<Skill> availableSkills = skillDao.getSkillsNotByUser(userId);

	        Credit credit = creditDao.getCreditByUserId(userId);
	        int currentBalance = (credit != null) ? credit.getCurrentBalance() : 0;

	        List<Credit> transactions = new ArrayList<Credit>();
	        if (credit != null) transactions.add(credit);

	        List<Rating> ratings = ratingDao.getRatingsByRatedUserId(userId);
	        Double avgRating = ratingDao.getAverageRatingByUserId(userId);
	        avgRating = (avgRating != null) ? avgRating : 0.0;

	        model.addAttribute("userName", loggedInUser.getName());
	        model.addAttribute("loggedInUserId", userId);

	        model.addAttribute("exchangesList", allExchanges);
	        model.addAttribute("exchangesCount", exchangesCount);
	        model.addAttribute("incomingRequests", incomingRequests);
	        model.addAttribute("outgoingRequests", outgoingRequests);

	        model.addAttribute("skillsOffered", skillsOffered);
	        model.addAttribute("skillsWanted", skillsWanted);
	        model.addAttribute("availableSkills", availableSkills);

	        model.addAttribute("credit", credit);
	        model.addAttribute("credits", currentBalance);
	        model.addAttribute("transactions", transactions);

	        model.addAttribute("ratings", ratings);
	        model.addAttribute("rating", avgRating);

	        return "customer"; 

	    } catch (Exception e) {
	        e.printStackTrace();
	        return "error";
	    }
	}
	
	@PostMapping("/sendExchangeRequest")
    public String sendExchangeRequest(@RequestParam Long skillId, HttpSession session) {
        try {
            User loggedInUser = (User) session.getAttribute("loggedInUser");
            if (loggedInUser == null) return "redirect:/login";

            Long fromUserId = loggedInUser.getId();

            Skill skill = skillDao.getSkillById(skillId);
            if (skill == null || skill.getUserId().equals(fromUserId)) {
                return "redirect:/userDashboard";
            }

            Exchange ex = new Exchange();
            ex.setFromUserId(fromUserId);
            ex.setToUserId(skill.getUserId());
            ex.setSkillRequestedId(skillId);
            ex.setSkillOfferedId(skill.getId());
            ex.setStatus(ExchangeStatus.PENDING);
            ex.setExchangeDate(LocalDate.now());

            exchangeDao.addExchange(ex);

            return "redirect:/userDashboard";

        } catch (Exception e) {
            e.printStackTrace();
            return "error";
        }
    }

    @PostMapping("/updateExchangeStatus")
    public String updateExchangeStatus(@RequestParam Long exchangeId, 
                                       @RequestParam String action,
                                       HttpSession session) {
        try {
            User loggedInUser = (User) session.getAttribute("loggedInUser");
            if (loggedInUser == null) return "redirect:/login";

            Exchange ex = exchangeDao.getExchangeById(exchangeId);
            if (ex == null || !ex.getToUserId().equals(loggedInUser.getId())) {
                return "redirect:/userDashboard";
            }

            if (!ex.getStatus().equals(ExchangeStatus.PENDING)) {
                return "redirect:/userDashboard";
            }

            if ("accept".equalsIgnoreCase(action)) {
                ex.setStatus(ExchangeStatus.ACCEPTED);

                Credit fromCredit = creditDao.getCreditByUserId(ex.getFromUserId());
                Credit toCredit = creditDao.getCreditByUserId(ex.getToUserId());

                if (fromCredit != null) {
                    fromCredit.setEarned(fromCredit.getEarned() + 25);
                    fromCredit.setCurrentBalance(fromCredit.getCurrentBalance() + 25);
                    creditDao.updateCredit(fromCredit);
                }

                if (toCredit != null) {
                    toCredit.setEarned(toCredit.getEarned() + 25);
                    toCredit.setCurrentBalance(toCredit.getCurrentBalance() + 25);
                    creditDao.updateCredit(toCredit);
                }

            } else if ("reject".equalsIgnoreCase(action)) {
                ex.setStatus(ExchangeStatus.REJECTED);

                Credit fromCredit = creditDao.getCreditByUserId(ex.getFromUserId());
                if (fromCredit != null) {
                    fromCredit.setSpent(fromCredit.getSpent() + 5);
                    fromCredit.setCurrentBalance(fromCredit.getCurrentBalance() - 5);
                    creditDao.updateCredit(fromCredit);
                }
            }

            exchangeDao.updateExchange(ex);
            return "redirect:/userDashboard";

        } catch (Exception e) {
            e.printStackTrace();
            return "error";
        }
    }
	
	@RequestMapping(value = "/registerUser", method = RequestMethod.POST)
	public String registerUser(HttpServletRequest request) {
	    try {
	        String name = request.getParameter("fullName");
	        String email = request.getParameter("email");
	        String phone = request.getParameter("phone");
	        String password = request.getParameter("password");
	        String address = request.getParameter("address");
	        String bio = request.getParameter("bio");
	        String skillsOffered = request.getParameter("skillsOffered");
	        String skillsNeeded = request.getParameter("skillsNeeded");

	        Role role = Role.USER;
	        Status status = Status.ACTIVE;

	        User user = new User(
	            name, email, phone, password,
	            address, bio, skillsOffered, skillsNeeded,
	            role, status
	        );
	        userDao.addUser(user);

	        Long userId = user.getId();
	        
	        Credit credit = new Credit(userId, 0, 0, 50);
	        creditDao.addCredit(credit);

	        if (skillsOffered != null && !skillsOffered.isEmpty()) {
	            for (String skill : skillsOffered.split(",")) {
	                Skill s = new Skill(
	                    userId,
	                    skill.trim(),
	                    "General",
	                    "Skill offered by user",
	                    user.address,
	                    true,
	                    LocalDate.now()
	                );
	                skillDao.addSkill(s);
	            }
	        }

	        if (skillsNeeded != null && !skillsNeeded.isEmpty()) {
	            for (String skill : skillsNeeded.split(",")) {
	                Skill s = new Skill(
	                    userId,
	                    skill.trim(),
	                    "Learning",
	                    "Skill needed by user",
	                    "Online",
	                    true,
	                    LocalDate.now()
	                );
	                skillDao.addSkill(s);
	            }
	        }

	        request.getSession().setAttribute("loggedInUser", user);

	        return "redirect:/userDashboard";

	    } catch (Exception e) {
	        e.printStackTrace();
	        return "error"; 
	    }
	}

	@RequestMapping(value = "/changePassword", method = RequestMethod.POST)
	public String changePassword(HttpServletRequest request) {
	    try {
	        User loggedInUser = (User) request.getSession().getAttribute("loggedInUser");
	        if (loggedInUser == null) {
	            return "redirect:/login";
	        }

	        String currentPassword = request.getParameter("currentPassword");
	        String newPassword = request.getParameter("newPassword");
	        String confirmPassword = request.getParameter("confirmPassword");

	        if (!loggedInUser.getPassword().equals(currentPassword)) {
	            request.setAttribute("msg", "Current password is incorrect!");
	            return "userDashboard";
	        }

	        if (!newPassword.equals(confirmPassword)) {
	            request.setAttribute("msg", "New passwords do not match!");
	            return "userDashboard";
	        }

	        loggedInUser.setPassword(newPassword);
	        userDao.updateUser(loggedInUser);

	        request.setAttribute("msg", "Password updated successfully!");
	        return "userDashboard";

	    } catch (Exception e) {
	        e.printStackTrace();
	        request.setAttribute("msg", "Something went wrong. Try again!");
	        return "userDashboard";
	    }
	}

	@RequestMapping(value = "/loginUser", method = RequestMethod.POST)
	public String loginUser(HttpServletRequest request, HttpSession session) {
	    try {
	        String email = request.getParameter("email");
	        String password = request.getParameter("password");

	        User user = userDao.getUserByEmail(email);

	        if (user == null) {
	            request.setAttribute("errorMessage", "User not found!");
	            return "login";
	        }

	        if (!user.getPassword().equals(password)) {
	            request.setAttribute("errorMessage", "Invalid password!");
	            return "login";
	        }

	        if (user.getStatus() == Status.PENDING) {
	            request.setAttribute("errorMessage", "Your account is inactive. Contact admin.");
	            return "login";
	        }

	        session.setAttribute("loggedInUser", user);

	        if (user.getRole().name().equals("ADMIN")) {
	            return "redirect:/adminDashboard";
	        } else {
	            return "redirect:/userDashboard";
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        request.setAttribute("errorMessage", "Something went wrong. Try again.");
	        return "login";
	    }
	}

}
