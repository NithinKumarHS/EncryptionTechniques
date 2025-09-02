package mypackage;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class MainServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String algorithm = request.getParameter("algorithm");
        String action    = request.getParameter("action");
        String inputText = request.getParameter("inputText");
        String result    = "";

        try {
            if ("caesar".equals(algorithm)) {
                int shift = 0;
                try {
                    shift = Integer.parseInt(request.getParameter("shift")) % 26;
                    if (shift < 0) shift += 26;
                } catch (Exception e) {
                    throw new IllegalArgumentException("Invalid shift value.");
                }
                if ("encrypt".equals(action)) {
                    result = CaesarCipher.encrypt(inputText, shift);
                } else {
                    result = CaesarCipher.decrypt(inputText, shift);
                }
            } else if ("mono".equals(algorithm)) {
                String key = request.getParameter("key");
                MonoalphabeticCipher monoCipher;
                if (key != null && !key.trim().isEmpty()) {
                    monoCipher = new MonoalphabeticCipher(key.trim());
                } else {
                    monoCipher = new MonoalphabeticCipher(); // uses default key
                }
                if ("encrypt".equals(action)) {
                    result = monoCipher.encrypt(inputText);
                } else {
                    result = monoCipher.decrypt(inputText);
                }
            } else {
                throw new IllegalArgumentException("Unknown algorithm.");
            }
        } catch (IllegalArgumentException ex) {
            request.setAttribute("error", ex.getMessage());
        }

        request.setAttribute("outputText", result);
        RequestDispatcher rd = request.getRequestDispatcher("result.jsp");
        rd.forward(request, response);
    }
}
