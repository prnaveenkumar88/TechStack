package com.techstack.dao;

import java.util.List;
import com.techstack.model.Achievement;

public interface AchievementDAO {
    void save(Achievement achievement);
    void update(Achievement achievement);
    void delete(int id);
    Achievement findById(int id);
    List<Achievement> findByUserId(int userId);
}
