package com.techstack.dao;

import java.util.List;
import com.techstack.model.Experience;
import com.techstack.model.User;

public interface ExperienceDAO {
    void save(Experience experience);
    void update(Experience experience);
    void delete(int id);
    Experience findById(int id);
    List<Experience> findByUserId(int userId);
	void deleteByUserId(int userId);
}
