package co.sena.cimm.adso.registraduria.util;

import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.Properties;
import org.json.JSONObject; // Solo este, elimina el de H2

public class RecaptchaValidator {
    
    private static final String RECAPTCHA_VERIFY_URL = "https://www.google.com/recaptcha/api/siteverify";
    private final String secretKey;
    
    public RecaptchaValidator(Properties props) {
        this.secretKey = props.getProperty("recaptcha.secret.key");
        if (secretKey == null || secretKey.isEmpty()) {
            throw new IllegalArgumentException("Falta recaptcha.secret.key en db.properties");
        }
    }
    
    public boolean validar(String recaptchaResponse) {
        if (recaptchaResponse == null || recaptchaResponse.isEmpty()) {
            return false;
        }
        
        try {
            URL url = new URL(RECAPTCHA_VERIFY_URL);
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            
            String params = "secret=" + URLEncoder.encode(secretKey, StandardCharsets.UTF_8)
                          + "&response=" + URLEncoder.encode(recaptchaResponse, StandardCharsets.UTF_8);
            
            try (OutputStream os = conn.getOutputStream()) {
                os.write(params.getBytes(StandardCharsets.UTF_8));
            }
            
            StringBuilder response = new StringBuilder();
            try (BufferedReader br = new BufferedReader(
                    new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                String line;
                while ((line = br.readLine()) != null) {
                    response.append(line);
                }
            }
            
            JSONObject json = new JSONObject(response.toString());
            return json.getBoolean("success");
            
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}