package com.jgm.wildcanids.controller;

import com.jgm.wildcanids.entity.canids;
import com.jgm.wildcanids.service.CanidService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/canids")
public class CanidController {

    private final CanidService service;

    public CanidController(CanidService service) {
        this.service = service;
    }

    // Get all canids
    @GetMapping
    public List<canids> getAll() {
        return service.getAll();
    }

    // Get one canid by ID
    @GetMapping("/{id}")
    public ResponseEntity<canids> getById(@PathVariable Long id) {
        return service.getById(id)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    // Add new canid
    @PostMapping
    public ResponseEntity<canids> create(@RequestBody canids canid) {
        return ResponseEntity.ok(service.create(canid));
    }

    // Update existing canid
    @PutMapping("/{id}")
    public ResponseEntity<canids> update(@PathVariable Long id, @RequestBody canids updated) {
        return service.update(id, updated)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    // Delete canid
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> delete(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }

    // Filter by species
    @GetMapping("/species/{species}")
    public List<canids> findBySpecies(@PathVariable String species) {
        return service.findBySpecies(species);
    }

    // Search by name substring
    @GetMapping("/search")
    public List<canids> searchByName(@RequestParam("name") String name) {
        return service.searchByName(name);
    }
}