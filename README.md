
# 🔐 Encryption Techniques

### Explore Classical Encryption Through an Interactive Java Web Application

Encryption Techniques is a Java-based web application that demonstrates two classical substitution ciphers — **Caesar Cipher** and **Monoalphabetic Cipher**. It provides an interface to encrypt and decrypt text, experiment with different keys, and view the transformed output.

---

## ✨ What Can You Explore?

| Cipher | How It Works | Customization |
|---|---|---|
| **Caesar Cipher** | Shifts each alphabet character by a specified number of positions | Choose a shift value from 0–25 |
| **Monoalphabetic Cipher** | Replaces each alphabet character using a substitution alphabet | Use the default key or provide a custom key |

## 🚀 Features

- **Two Encryption Techniques** – Switch between Caesar and Monoalphabetic ciphers.
- **Encrypt & Decrypt** – Perform both operations using the selected algorithm.
- **Custom Caesar Shift** – Configure the shift value, including ROT13 using a shift of 13.
- **Custom Substitution Key** – Enter a 26-character key containing unique A–Z letters.
- **Interactive Key Controls** – Shuffle or reset the Monoalphabetic cipher key.
- **Live Caesar Preview** – See the Caesar cipher transformation while typing.
- **Output Management** – Copy the result or download it as a `.txt` file.
- **Input Utilities** – Use demo text, clear the input, and view character counts.
- **Theme Switching** – Toggle between light and dark themes, with the selected theme persisted in the browser.

---

## 🧩 Understanding the Ciphers

### 1. Caesar Cipher

<details>
<summary><strong>View explanation</strong></summary>

The Caesar Cipher is a substitution technique in which every alphabet character is shifted by a fixed number of positions.

**Example — Shift = 3**

| Original | Encrypted |
|---|---|
| HELLO | KHOOR |

The same shift value is used in reverse to decrypt the message.

</details>

### 2. Monoalphabetic Cipher

<details>
<summary><strong>View explanation</strong></summary>

The Monoalphabetic Cipher replaces each letter with another letter based on a substitution key.

**Default substitution key:**

```text
ABCDEFGHIJKLMNOPQRSTUVWXYZ
QWERTYUIOPASDFGHJKLZXCVBNM
```

Each original alphabet character maps to its corresponding character in the substitution key. Decryption reverses this mapping.

A custom key must contain exactly 26 unique English alphabet letters.

</details>

---

## 🖥️ Application Preview

### Encryption Interface

<!-- Replace this placeholder with your application screenshot -->
<p align="center">
  <img src="images/EncryptionInterface.png" alt="Encryption Interface" width="85%">
</p>

### Result Interface

<!-- Replace this placeholder with your result screenshot -->
<p align="center">
  <img src="images/ResultInterface.png" alt="Encryption Result" width="85%">
</p>

---

## ⚙️ How It Works

The application follows a simple request-processing workflow:

```text
             User Interface
                index.jsp
                   |
                   v
             MainServlet.java
                   |
          Reads user selections
          and input parameters
                   |
          +--------+--------+
          |                 |
          v                 v
     CaesarCipher    MonoalphabeticCipher
          |                 |
          +--------+--------+
                   |
                   v
              result.jsp
                   |
                   v
          Display transformed
                output
```

1. Enter the text in the application interface.
2. Select an encryption algorithm.
3. Choose whether to encrypt or decrypt.
4. Provide the required shift value or substitution key.
5. Submit the form for processing.
6. View, copy, or download the result.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Java | Cipher algorithms and server-side processing |
| Jakarta Servlets | Handle form submissions and application requests |
| JSP | Build the application and result pages |
| HTML5 | Page structure |
| CSS3 | Styling and responsive interface |
| JavaScript | Live preview, theme switching, and interactive controls |
| `web.xml` | Servlet configuration and URL mapping |

---

## 📁 Project Structure

```text
EncryptionTechniques/
└── EncryptionTechnique/
    └── src/
        └── main/
            ├── java/
            │   └── mypackage/
            │       ├── CaesarCipher.java
            │       ├── CipherUtils.java
            │       ├── MainServlet.java
            │       └── MonoalphabeticCipher.java
            │
            └── webapp/
                ├── index.jsp
                ├── result.jsp
                ├── META-INF/
                │   └── MANIFEST.MF
                └── WEB-INF/
                    └── web.xml
```

---

## ▶️ Running the Application

This repository contains a JSP and Jakarta Servlet web application.

1. Clone the repository:

   ```bash
   git clone https://github.com/NithinKumarHS/EncryptionTechniques.git
   ```

2. Open the project in a Java IDE that supports web applications.

3. Configure a Jakarta Servlet-compatible application server.

4. Configure the project deployment and required Jakarta Servlet dependencies.

5. Deploy the application and open its configured local URL in a browser.

> **Note:** The repository does not currently include a Maven or Gradle build descriptor. Server configuration and dependency setup may therefore be required in your IDE.

---

## 📚 Learning Outcomes

Working on this project provided practical exposure to:

- Understanding classical substitution encryption algorithms.
- Implementing encryption and decryption logic using Java.
- Handling HTTP POST requests with Jakarta Servlets.
- Connecting JSP pages with servlet-based processing.
- Validating user input and custom substitution keys.
- Building interactive web interfaces using JavaScript.
- Managing browser themes and client-side interactions.

---

## ⚠️ Important Security Note

Caesar and Monoalphabetic ciphers are classical encryption techniques intended for educational and demonstration purposes. They are not considered secure by modern cryptographic standards and should not be used to protect sensitive or confidential information.

---

## 👨‍💻 Author

**Nithin Kumar H S**

- GitHub: [@NithinKumarHS](https://github.com/NithinKumarHS)
- LinkedIn: [Nithin Kumar](https://www.linkedin.com/in/nithinkumarhs/)

---

<p align="center">
  If you find this project useful for learning classical encryption techniques, consider giving it a ⭐.
</p>
