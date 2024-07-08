// encryptionService.js
import CryptoJS from 'crypto-js';

const SECRET_KEY = 'gtB7xZQVNiIScRinu/jgftzkGSi9NxBq+RSsJWwcDdI=';
// fJSf0RWr4yL5zCzMFvapZEO4DZBRHBvg9CFNlrRkoHY=

const encryptData = (data) => {
  return CryptoJS.AES.encrypt(JSON.stringify(data), SECRET_KEY).toString();
};

const decryptData = (ciphertext) => {
  try {
    const bytes = CryptoJS.AES.decrypt(ciphertext, SECRET_KEY);
    const decryptedData = bytes.toString(CryptoJS.enc.Utf8);
    return JSON.parse(decryptedData);
  } catch (error) {
    console.error('Decryption failed:', error);
    throw new Error('Failed to decrypt data');
  }
};

export { encryptData, decryptData };
