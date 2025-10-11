package com.jgm.wildcanids.repository;

import com.jgm.wildcanids.entity.canids;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CanidRepository extends JpaRepository<canids, Long> {

    // Search by species (scientific name)
    List<canids> findBySpeciesIgnoreCase(String species);

    // Search by common name substring
    List<canids> findByNameContainingIgnoreCase(String name);
}