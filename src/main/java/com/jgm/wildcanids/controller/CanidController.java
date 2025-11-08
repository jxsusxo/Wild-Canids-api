package com.jgm.wildcanids.controller;

import com.jgm.wildcanids.entity.canids;
import com.jgm.wildcanids.service.CanidService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
@RequestMapping("/canids")
public class CanidController {

    private final CanidService service;

    public CanidController(CanidService service) {
        this.service = service;
    }

    // Get all canids
    @GetMapping
    public String getAll(Model model) {
        model.addAttribute("canidList", service.getAll());
        return "canid-list";
    }

    // Get one canid by ID
    @GetMapping("/{id}")
    public String getById(@PathVariable Long id, Model model) {
        model.addAttribute("canid", service.getById(id).orElse(null));
        return "canid-details";
    }

    // Show the form to create a new canid
    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("canid", new canids());
        return "canid-create";
    }

    // Add new canid
    @PostMapping("/new")
    public String create(@ModelAttribute("canid") canids canid) {
        service.create(canid);
        return "redirect:/canids";
    }

    // Show update form
    @GetMapping("/update/{id}")
    public String showUpdateForm(@PathVariable Long id, Model model) {
        model.addAttribute("canid", service.getById(id).orElse(null));
        return "canid-update";
    }

    // Update existing canid
    @PostMapping("/update")
    public String update(@ModelAttribute("canid") canids updated) {
        service.update(updated.getAnimalId(), updated);
        return "redirect:/canids";
    }

    // Delete canid
    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id) {
        service.delete(id);
        return "redirect:/canids";
    }
}