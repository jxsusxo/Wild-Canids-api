package com.jgm.wildcanids.service;

import com.jgm.wildcanids.entity.canids;
import com.jgm.wildcanids.repository.CanidRepository;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class CanidService {

    private final CanidRepository repo;

    public CanidService(CanidRepository repo) {
        this.repo = repo;
    }

    public List<canids> getAll() {
        return repo.findAll();
    }

    public Optional<canids> getById(Long id) {
        return repo.findById(id);
    }

    public canids create(canids canid) {
        return repo.save(canid);
    }

    public Optional<canids> update(Long id, canids updated) {
        return repo.findById(id).map(existing -> {
            existing.setName(updated.getName());
            existing.setSpecies(updated.getSpecies());
            existing.setDescription(updated.getDescription());

            // Only update image if provided
            if (updated.getImage() != null && !updated.getImage().trim().isEmpty()) {
                existing.setImage(updated.getImage());
            }

            return repo.save(existing);
        });
    }

    public void delete(Long id) {
        repo.deleteById(id);
    }

    public List<canids> findBySpecies(String species) {
        return repo.findBySpeciesIgnoreCase(species);
    }

    public List<canids> searchByName(String name) {
        return repo.findByNameContainingIgnoreCase(name);
    }
}