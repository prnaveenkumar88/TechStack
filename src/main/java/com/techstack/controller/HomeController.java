package com.techstack.controller;

import java.time.LocalDate;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.techstack.dao.LanguageKnownDAO;
import com.techstack.daoimpl.AboutMeDAOImpl;
import com.techstack.daoimpl.EducationDAOImpl;
import com.techstack.daoimpl.ExperienceDAOImpl;
import com.techstack.daoimpl.ProjectDAOImpl;
import com.techstack.daoimpl.SkillDAOImpl;
import com.techstack.daoimpl.UserDAOImpl;
import com.techstack.model.Education;
import com.techstack.model.Experience;
import com.techstack.model.LanguageKnown;
import com.techstack.model.Project;
import com.techstack.model.Skill;
import com.techstack.model.User;

import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {
	@Autowired
	private UserDAOImpl userDAOImpl;

	@Autowired
	private AboutMeDAOImpl aboutMeDAOImpl;

	@Autowired
	private LanguageKnownDAO languageKnownDAO;
	@Autowired
	private ProjectDAOImpl projectDAOImpl;

	@Autowired
	private SkillDAOImpl skillDAOImpl;
	@Autowired
	private ExperienceDAOImpl experienceDAOImpl;

	@Autowired
	private EducationDAOImpl educationDAOImpl;

	/**
	 * Utility method to fetch and update all core profile lists in the session.
	 * This ensures the homes.jsp always gets fresh data.
	 */
	private void refreshUserLists(HttpSession session, User user) {
		if (user != null) {
			session.setAttribute("educations", educationDAOImpl.findByUserId(user.getId()));
			session.setAttribute("experiences", experienceDAOImpl.findByUserId(user.getId()));
			session.setAttribute("projects", projectDAOImpl.findByUserId(user.getId()));
			// Languages are typically fetched into the Model in the @GetMapping("/profile")
		}
	}

	@RequestMapping("/")
	public String login() {
		return "login";
	}

	@RequestMapping("/login")
	public String loginAdmin() {
		return "login";
	}

	@RequestMapping("/viewerslogin")
	public String viewerslogin(@RequestParam("usernameOrEmail") String usernameOrEmail,
	                           HttpSession session) {

	    User user = userDAOImpl.findByUsername(usernameOrEmail);

	    if (user == null) {
	        session.setAttribute("LoginPageMessage", "User not found");
	        return "login";
	    }

	    session.setAttribute("user", user);
	    session.setAttribute("role", "viewer"); // 👈 key line

	    return "redirect:/profile";  // 🔥 profile runs first
	}



	@RequestMapping("/addExperience")
	public String addExperience() {
		return "addExperience";
	}

	@RequestMapping("/updateProfile")
	public String profile() {
		return "updateProfile";
	}

	@GetMapping("/addEducation")
	public String showAddEducationPage(HttpSession session) {
		User user = (User) session.getAttribute("user");
		if (user == null) {
			return "login";
		}
		return "addEducation";
	}

	@GetMapping("/education")
	public String showEducation(HttpSession session) {
		User user = (User) session.getAttribute("user");
		if (user != null) {
			refreshUserLists(session, user);
			System.out
					.println("Educations list size: " + ((List<Education>) session.getAttribute("educations")).size());
		}
		return "education";
	}

	@RequestMapping("/experience")
	public String experience(HttpSession session) {
		User user = (User) session.getAttribute("user");
		if (user != null) {
			refreshUserLists(session, user);
		}
		return "experience";
	}

	@GetMapping("/addProject")
	public String showAddProjectForm() {
		return "addProject";
	}

	@RequestMapping("/viewlogin")
	public String viewlogin() {
		return "viewlogin";
	}

	@RequestMapping("/project")
	public String project() {
		return "project";
	}

	@RequestMapping("/register")
	public String register() {
		return "register";
	}

	@RequestMapping("/EditPhoto")
	public String editPhoto() {
		return "EditPhoto";
	}

	@RequestMapping("/registerUser")
	public String registerUser(@RequestParam("fullname") String fullName, @RequestParam("email") String email,
			@RequestParam("username") String username, @RequestParam("password") String password,
			@RequestParam("confirmPassword") String confirmPassword, @RequestParam("phoneNumber") String phoneNumber,
			@RequestParam("linkedin") String linkedin, HttpSession session) {
		User user;
		if (password.equals(confirmPassword)) {
			try {
				user = new User(fullName, username, password, email, phoneNumber);
				user.setLinkedIn(linkedin);
				userDAOImpl.save(user);
			} catch (Exception e) {
				User userwithUsername = userDAOImpl.findByUsername(username);
				{
					if (userwithUsername != null && (userwithUsername.getEmail().equals(email)
							|| userwithUsername.getPhoneNumber().equals(phoneNumber))) {
						session.setAttribute("LoginPageMessage",
								"This username already exists. Please try logging in.");
						return "login";
					}
				}
				session.setAttribute("RegisterPageMessage",
						"This username is already taken. Please choose a different one.");
				return "register";
			}
			session.setAttribute("LoginPageMessage", "Registration successful! Please log in.");
			return "login";
		}
		return "register";
	}

	@RequestMapping("/reqTologin")
	public String reqtologin(@RequestParam("usernameOrEmail") String usernameOrEmail,
			@RequestParam("password") String password, HttpSession session) {

		try {
			User user = userDAOImpl.findByUsername(usernameOrEmail);

			if (user != null && user.getPassword().equals(password)) {
				session.setAttribute("user", user);
				refreshUserLists(session, user); // educations / experiences / projects
				return "redirect:/profile"; // 🔥 must redirect
			}

			session.setAttribute("LoginPageMessage", "The password you entered is incorrect. Please try again.");
			return "login";

		} catch (Exception e) {
			session.setAttribute("LoginPageMessage", "No account found with the given details.");
			return "login";
		}
	}

	@RequestMapping("/updatePhoto")
	public String updateProfilePhoto(@RequestParam("profilePhoto") MultipartFile file, HttpSession session) {

		User user = (User) session.getAttribute("user");

		// CRITICAL: Check for null user immediately and redirect to login
		if (user == null) {
			return "redirect:/login";
		}

		// The rest of the logic only runs if the user is authenticated
		try {
			if (!file.isEmpty()) {
				user.setProfilePhoto(file.getBytes());
				userDAOImpl.update(user);
				session.setAttribute("user", user); // Update session with the latest user
			}
		} catch (Exception e) {
			e.printStackTrace();
			// Return a generic error page, or redirect to a page with an error message
			return "error";
		}

		// Redirect to profile to see the changes and refresh data
		return "redirect:/profile";
	}

	@RequestMapping("/profilePhoto")
	public void getProfilePhoto(HttpSession session, HttpServletResponse response) {
		try {
			User user = (User) session.getAttribute("user");
			if (user != null && user.getProfilePhoto() != null) {
				response.setContentType("image/jpeg"); // or "image/png"
				response.getOutputStream().write(user.getProfilePhoto());
				response.getOutputStream().flush();
			} else {
				// fallback if no photo uploaded
				response.sendError(HttpServletResponse.SC_NOT_FOUND);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	@RequestMapping("/EditAboutMe")
	public String editAboutMe() {
		return "editAboutMe";
	}

	@PostMapping("/UpdateAboutMe")
	public String UpdateAboutMe(@RequestParam("description") String description, HttpSession session) {

		User user = (User) session.getAttribute("user");

		// CRITICAL: If the user is null, immediately redirect to login.
		if (user == null) {
			return "redirect:/login";
		}

		// Now that 'user' is guaranteed not to be null, we can proceed.
		try {
			user.setDescription(description);

			// Update the user in the database
			userDAOImpl.update(user);

			// Update the user object in the session to reflect the new description
			session.setAttribute("user", user);

		} catch (Exception e) {
			e.printStackTrace();
			// Optional: Add an error message to the session/model if the database update
			// fails
		}
		// Always redirect back to the profile page (which refreshes the data)
		return "redirect:/profile";
	}

	@GetMapping("/profile")
	public String showProfile(HttpSession session, Model model) {

	    User user = (User) session.getAttribute("user");

	    if (user != null) {
	        model.addAttribute("languages",
	            languageKnownDAO.getLanguagesByUserId(user.getId()));
	        refreshUserLists(session, user);
	    }

	    model.addAttribute("user", user);

	    // decide view based on role
	    String role = (String) session.getAttribute("role");

	    if ("viewer".equals(role)) {
	        return "view";   // viewer page
	    }

	    return "homes";     // owner page
	}


	@RequestMapping("/saveProject")
	public String saveProject(@RequestParam("name") String name,
			@RequestParam("shortDescription") String shortDescription,
			@RequestParam("longDescription") String longDescription, @RequestParam("skillsUsed") String skillsUsed,
			@RequestParam("githubLink") String githubLink, @RequestParam("liveDemoLink") String liveDemoLink,
			HttpSession session) {
		User user = (User) session.getAttribute("user");
		// 🔥 CRITICAL FIX: If user is null, immediately redirect to the login endpoint.
		if (user == null) {
			// Optional: set a message to explain why they were redirected
			session.setAttribute("LoginPageMessage", "Please log in to save a project.");
			return "redirect:/login";
		}

		try {
			Project project = new Project();
			project.setName(name);
			project.setShortDescription(shortDescription);
			project.setLongDescription(longDescription);
			project.setGithubLink(githubLink);
			project.setLiveDemoLink(liveDemoLink);
			project.setUser(user);
			projectDAOImpl.save(project);

			String[] skills = skillsUsed.split(",");
			for (String skil : skills) {
				Skill skill = new Skill();
				skill.setSkillName(skil.trim());
				skill.setUser(user);
				skillDAOImpl.save(skill); // Assuming skillDAOImpl handles duplicates/checks
			}

			session.setAttribute("ProjectPageMessage", "Project added successfully!");
			return "redirect:/profile"; // Redirect to refresh the profile view

		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("ProjectPageMessage", "Error saving project. Please try again.");
			return "addProject";
		}
	}

	@RequestMapping("/saveExperience")
	public String saveExperience(@RequestParam("companyName") String companyName, @RequestParam("role") String role,
			@RequestParam("startDate") String startDate,
			@RequestParam(value = "endDate", required = false) String endDate,
			@RequestParam("description") String description, HttpSession session) {

		User user = (User) session.getAttribute("user");

		// 🔥 CRITICAL FIX: If user is null, immediately redirect to the login endpoint.
		if (user == null) {
			session.setAttribute("LoginPageMessage", "Please log in to save an experience.");
			return "redirect:/login";
		}

		try {
			// The previous code had a redundant null check inside the try block, now
			// simplified:
			LocalDate start = LocalDate.parse(startDate);
			// Using a check similar to your original code for endDate parsing
			LocalDate end = (endDate != null && !endDate.isEmpty()) ? LocalDate.parse(endDate) : null;

			Experience exp = new Experience();
			exp.setCompanyName(companyName);
			exp.setRole(role);
			exp.setStartDate(start);
			exp.setEndDate(end);
			exp.setDescription(description);
			exp.setUser(user);

			experienceDAOImpl.save(exp);

			session.setAttribute("ExperiencePageMessage", "Experience added successfully!");
			return "redirect:/profile"; // Redirect to refresh the profile view

		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("ExperiencePageMessage",
					"Error saving experience. Please ensure dates are valid. Try again.");
			return "addExperience";
		}
	}

	@PostMapping("/saveEducation")
	public String saveEducation(@RequestParam("institutionName") String institutionName,
			@RequestParam("degree") String degree, @RequestParam("fieldOfStudy") String fieldOfStudy,
			@RequestParam("startYear") int startYear,
			@RequestParam(value = "endYear", required = false) Integer endYear,
			@RequestParam("percentage") int percentage, HttpSession session) {

		// 1. Get the user object from the session.
		User user = (User) session.getAttribute("user");

		// 2. CRITICAL: If the user is null (not logged in), abort and redirect to
		// login.
		if (user == null) {
			// Stop execution here if no user is found.
			return "redirect:/login"; // Use redirect to force a full login page load
		}

		// 3. The rest of the code is executed ONLY if 'user' is guaranteed not to be
		// null.
		try {
			Education edu = new Education();
			edu.setInstitutionName(institutionName);
			edu.setDegree(degree);
			edu.setFieldOfStudy(fieldOfStudy);
			edu.setStartYear(startYear);
			edu.setEndYear(endYear); // endYear is already Integer, can be null
			edu.setPercentage(percentage);
			edu.setUser(user);

			educationDAOImpl.save(edu);

			// Use redirect to refresh the profile page and show the new entry
			return "redirect:/profile";

		} catch (Exception e) {
			e.printStackTrace();
			// Handle database or parsing errors
			return "addEducation";
		}
	}

	@PostMapping("/updateProfile")
	public String updateProfile(@RequestParam("name") String name, @RequestParam("username") String username,
			@RequestParam("email") String email, @RequestParam("phoneNumber") String phoneNumber,
			@RequestParam("linkedIn") String linkedIn, @RequestParam("location") String location, HttpSession session) {

		User user = (User) session.getAttribute("user");

		// CRITICAL: Check for null user immediately and redirect to login
		if (user == null) {
			return "redirect:/login";
		}

		// Now we are guaranteed 'user' is not null, so we proceed with updates
		try {
			user.setName(name);
			user.setEmail(email);
			user.setPhoneNumber(phoneNumber);
			user.setLinkedIn(linkedIn);
			user.setLocation(location);

			// Save changes in DB
			userDAOImpl.update(user);

			// Update session user with the latest data
			session.setAttribute("user", user);

		} catch (Exception e) {
			e.printStackTrace();
			// Log error and optionally redirect to an error page or back to the form
			// For simplicity, we just redirect to profile and let the user re-try.
		}

		// Redirect back to profile page (which will fetch the latest user data)
		return "redirect:/profile";
	}

}