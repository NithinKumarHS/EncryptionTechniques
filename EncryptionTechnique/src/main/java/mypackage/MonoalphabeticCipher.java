package mypackage;

public class MonoalphabeticCipher {
    // Default key (26 unique uppercase letters)
    private String key = "QWERTYUIOPASDFGHJKLZXCVBNM";

    // Default constructor
    public MonoalphabeticCipher() {
    }

    // Constructor that accepts a custom key
    public MonoalphabeticCipher(String key) {
        if (!isValidKey(key)) {
            throw new IllegalArgumentException("Invalid monoalphabetic key. It must be 26 unique A-Z letters.");
        }
        this.key = key.toUpperCase();
    }

    // Validate: 26 chars, only A-Z, all unique
    private boolean isValidKey(String k) {
        if (k == null) return false;
        k = k.toUpperCase();
        if (k.length() != 26) return false;
        boolean[] seen = new boolean[26];
        for (int i = 0; i < 26; i++) {
            char ch = k.charAt(i);
            if (ch < 'A' || ch > 'Z') return false;
            int idx = ch - 'A';
            if (seen[idx]) return false;
            seen[idx] = true;
        }
        return true;
    }

    public String encrypt(String text) {
        if (text == null) return "";
        StringBuilder result = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (Character.isUpperCase(c)) {
                result.append(key.charAt(c - 'A'));
            } else if (Character.isLowerCase(c)) {
                result.append(Character.toLowerCase(key.charAt(c - 'a')));
            } else {
                result.append(c);
            }
        }
        return result.toString();
    }

    public String decrypt(String text) {
        if (text == null) return "";
        StringBuilder result = new StringBuilder(text.length());
        // Precompute reverse map for speed: keyChar -> alphabet index
        int[] rev = new int[26];
        for (int i = 0; i < 26; i++) {
            rev[key.charAt(i) - 'A'] = i;
        }
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (Character.isUpperCase(c)) {
                int idx = c - 'A';
                // Find original letter via reverse map
                // But c is ciphertext letter; map needs position of c in key
                int posInKey = -1;
                char upperC = c;
                // Map: ciphertext letter -> index in alphabet
                posInKey = indexOfUpperInKey(upperC);
                if (posInKey >= 0) {
                    result.append((char) ('A' + posInKey));
                } else {
                    // If not found (shouldn't happen with valid key), append as-is
                    result.append(c);
                }
            } else if (Character.isLowerCase(c)) {
                char upper = Character.toUpperCase(c);
                int posInKey = indexOfUpperInKey(upper);
                if (posInKey >= 0) {
                    result.append((char) ('a' + posInKey));
                } else {
                    result.append(c);
                }
            } else {
                result.append(c);
            }
        }
        return result.toString();
    }

    // Helper: locate uppercase letter in key (0-25), -1 if not found
    private int indexOfUpperInKey(char upperC) {
        for (int i = 0; i < 26; i++) {
            if (key.charAt(i) == upperC) return i;
        }
        return -1;
    }
}
