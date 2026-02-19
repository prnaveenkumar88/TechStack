package com.techstack.dao;

import java.util.List;
import com.techstack.model.Education;

public interface EducationDAO {
    void save(Education education);
    void update(Education education);
    void delete(int id);
    Education findById(int id);
    List<Education> findByUserId(int userId);
}
