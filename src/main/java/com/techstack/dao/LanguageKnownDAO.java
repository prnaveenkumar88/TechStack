package com.techstack.dao;

import java.util.List;
import com.techstack.model.LanguageKnown;

public interface LanguageKnownDAO {

    // Save a new language for a user
    void addLanguage(LanguageKnown language);

    // Get all languages for a given user
    List<LanguageKnown> getLanguagesByUserId(int userId);

    // Delete a language by ID
    void deleteLanguage(int languageId);

    // Update an existing language
    void updateLanguage(LanguageKnown language);
}
