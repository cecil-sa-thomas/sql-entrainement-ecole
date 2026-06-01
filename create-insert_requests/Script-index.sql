CREATE INDEX idx_notes_etudiant ON notes(id_etudiant);

CREATE INDEX idx_notes_cours ON notes(id_cours);

CREATE INDEX idx_inscriptions_etudiant ON inscriptions(id_etudiant);

CREATE INDEX idx_inscriptions_cours ON inscriptions(id_cours);
