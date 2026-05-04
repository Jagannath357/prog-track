package com.progtrack.model;

public class ScoreData {
    private String label;
    private float score;

    public ScoreData(String label, float score) {
        this.label = label;
        this.score = score;
    }

    public String getLabel() { return label; }
    public float getScore() { return score; }
}