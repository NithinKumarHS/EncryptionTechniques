package mypackage;

public class CaesarCipher {
    public static String encrypt(String text, int shift) {
        if (text == null) return "";
        StringBuilder result = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (Character.isLetter(c)) {
                boolean upper = Character.isUpperCase(c);
                char base = upper ? 'A' : 'a';
                int offset = (c - base + shift) % 26;
                result.append((char)(base + offset));
            } else {
                result.append(c);
            }
        }
        return result.toString();
    }

    public static String decrypt(String text, int shift) {
        return encrypt(text, (26 - (shift % 26)) % 26);
    }
}
