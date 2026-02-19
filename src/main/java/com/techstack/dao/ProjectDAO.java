package com.techstack.dao;

import java.util.List;
import com.techstack.model.Project;

public interface ProjectDAO {
    void save(Project project);
    void update(Project project);
    void delete(int id);
    Project findById(int id);
    List<Project> findByUserId(int userId);
}
