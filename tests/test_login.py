import unittest
import time
import os
from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from datetime import datetime

class TestLogin(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        # Configuración del navegador (Chrome)
        chrome_options = Options()
         

        chrome_options.binary_location = "C:\\Program Files\\Google\\Chrome\\Application\\chrome.exe"
        service = Service("chromedriver.exe")  # asegúrate que está en el proyecto o PATH
        cls.driver = webdriver.Chrome(service=service, options=chrome_options)
        cls.driver.maximize_window()

        # Crear carpeta para screenshots si no existe
        if not os.path.exists("screenshots"):
            os.makedirs("screenshots")

    def take_screenshot(self, name):
        """Guarda un screenshot con fecha y hora"""
        timestamp = datetime.now().strftime("%Y-%m-%d_%H-%M-%S")
        filename = f"screenshots/{name}_{timestamp}.png"
        self.driver.save_screenshot(filename)
        print(f"Screenshot guardado en: {filename}")

    def test_login_success(self):
        """Prueba login exitoso"""
        self.driver.get("http://127.0.0.1:8000/accounts/login/")  

        # Completar formulario con usuario válido
        self.driver.find_element(By.NAME, "username").send_keys("jose")
        self.driver.find_element(By.NAME, "password").send_keys("jose")
        self.driver.find_element(By.NAME, "password").send_keys(Keys.RETURN)

        time.sleep(2)
        self.take_screenshot("login_success")

        
        self.assertIn("Bienvenido a SmartBooking", self.driver.page_source)
        self.assertIn("Hola, jose", self.driver.page_source)

    def test_login_fail(self):
        """Prueba login fallido"""
        self.driver.get("http://127.0.0.1:8000/accounts/login/")

        # Completar formulario con credenciales incorrectas
        self.driver.find_element(By.NAME, "username").send_keys("fakeuser")
        self.driver.find_element(By.NAME, "password").send_keys("wrongpass")
        self.driver.find_element(By.NAME, "password").send_keys(Keys.RETURN)

        time.sleep(2)
        self.take_screenshot("login_fail")

        
        self.assertIn(
            "Por favor, introduzca un nombre de usuario y clave correctos",
            self.driver.page_source
        )

    @classmethod
    def tearDownClass(cls):
        cls.driver.quit()

if __name__ == "__main__":
    unittest.main()
