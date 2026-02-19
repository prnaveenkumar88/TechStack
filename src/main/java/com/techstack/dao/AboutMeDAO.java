package com.techstack.dao;

import com.techstack.model.AboutMe;

public interface AboutMeDAO {
    void save(AboutMe aboutMe);
    void update(AboutMe aboutMe);
    void delete(int id);
    AboutMe findById(int id);
    AboutMe findByUserId(int userId);
}
