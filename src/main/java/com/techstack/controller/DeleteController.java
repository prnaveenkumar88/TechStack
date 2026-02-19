package com.techstack.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.techstack.daoimpl.EducationDAOImpl;
import com.techstack.daoimpl.ExperienceDAOImpl;
import com.techstack.daoimpl.ProjectDAOImpl;

import jakarta.servlet.http.HttpSession;

@Controller
public class DeleteController {

    @Autowired
    private EducationDAOImpl educationDAOImpl;

    @Autowired
    private ExperienceDAOImpl experienceDAOImpl;

    @Autowired
    private ProjectDAOImpl projectDAOImpl;

    // ------------------ DELETE EDUCATION ------------------
    @RequestMapping("/deleteEducation")
    public String deleteEducation(@RequestParam("id") int id, HttpSession session, RedirectAttributes redirectAttributes) {
        
    	try {
            System.out.println("Deleting Education ID: " + id);
            educationDAOImpl.delete(id);
            redirectAttributes.addFlashAttribute("deleteMessage", "Education deleted successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("deleteMessage", "Error deleting education.");
        }
        return "redirect:/profile";
    }

    // ------------------ DELETE EXPERIENCE ------------------
    @PostMapping("/deleteExperience")
    public String deleteExperience(@RequestParam("id") int id, RedirectAttributes redirectAttributes) {
        try {
            System.out.println("Deleting Experience ID: " + id);
            experienceDAOImpl.delete(id);
            redirectAttributes.addFlashAttribute("deleteMessage", "Experience deleted successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("deleteMessage", "Error deleting experience.");
        }
        return "redirect:/profile";
    }

    // ------------------ DELETE PROJECT ------------------
    @PostMapping("/deleteProject")
    public String deleteProject(@RequestParam("id") int id, RedirectAttributes redirectAttributes) {
        try {
            System.out.println("Deleting Project ID: " + id);
            projectDAOImpl.delete(id);
            redirectAttributes.addFlashAttribute("deleteMessage", "Project deleted successfully!");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("deleteMessage", "Error deleting project.");
        }
        return "redirect:/profile";
    }
}
