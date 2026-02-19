package com.techstack.dao;

import java.util.List;
import com.techstack.model.SocialLink;

public interface SocialLinkDAO {
    void save(SocialLink socialLink);
    void update(SocialLink socialLink);
    void delete(int id);
    SocialLink findById(int id);
    List<SocialLink> findByUserId(int userId);
}
