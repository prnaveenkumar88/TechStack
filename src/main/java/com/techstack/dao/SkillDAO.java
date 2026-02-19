package com.techstack.dao;

import java.util.List;
import com.techstack.model.Skill;

public interface SkillDAO {
    void save(Skill skill);
    void update(Skill skill);
    void delete(int id);
    Skill findById(int id);
    List<Skill> findByUserId(int userId);
}
