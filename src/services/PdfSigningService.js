// src/services/PdfSigningService.js

import forge from '@digitalbazaar/forge';
import pdfjs from 'pdfjs-dist';
const  signPKCS7 =(pdfBytes, certificatePromise, privateKeyPromise) =>{
    const [certificatePem, privateKeyPem] = await Promise.all([certificatePromise, privateKeyPromise]);

    const certificate = forge.pki.certificateFromPem(certificatePem);
    const privateKey = forge.pki.privateKeyFromPem(privateKeyPem);

    const p7 = forge.pkcs7.createSignedData();
    p7.content = new forge.util.ByteBuffer(pdfBytes);
    p7.addCertificate(certificate);
    p7.addSigner({
        key: privateKey,
        certificate: certificate,
        digestAlgorithm: forge.pki.oids.sha256,
        authenticatedAttributes: [
            { type: forge.pki.oids.contentType, value: forge.pki.oids.data },
            { type: forge.pki.oids.messageDigest },
            { type: forge.pki.oids.signingTime, value: new Date() },
        ],
    });
    p7.sign({ detached: true });
    return forge.asn1.toDer(p7.toAsn1()).getBytes();
}

const  signPDF=({ pdfFile }) =>{
    const certificatePromise = fetch('chemin/vers/votre/certificat/certificate.pem').then(response => response.text());
    const privateKeyPromise = fetch('chemin/vers/votre/cle/privee/private-key.pem').then(response => response.text());

    return new Promise((resolve, reject) => {
        this.loadPDFData(pdfFile)
            .then(async pdfData => {
                try {
                    const pdfBytes = await this.getPDFBytes(pdfData);
                    const pkcs7Buffer = await signPKCS7(pdfBytes, certificatePromise, privateKeyPromise);
                    const signedPdfBytes = this.combinePDFAndPKCS7(pdfBytes, pkcs7Buffer);
                    resolve(signedPdfBytes);
                } catch (error) {
                    reject(error);
                }
            })
            .catch(reject);
    });
}


class PdfSigningService {
    async signPDF({ pdfFile }) {
        const certificatePromise = fetch('certs/certificate.pem').then(response => response.text());
        const privateKeyPromise = fetch('certs/private-key.pem').then(response => response.text());

        return new Promise((resolve, reject) => {
            Promise.all([certificatePromise, privateKeyPromise])
                .then(async ([certificatePem, privateKeyPem]) => {
                    try {
                        const certificate = forge.pki.certificateFromPem(certificatePem);
                        const privateKey = forge.pki.privateKeyFromPem(privateKeyPem);

                        const pdfData = await this.loadPDFData(pdfFile);
                        const pdfBytes = await this.getPDFBytes(pdfData);

                        const pkcs7Buffer = await this.signPKCS7(pdfBytes, certificate, privateKey);

                        const signedPdfBytes = this.combinePDFAndPKCS7(pdfBytes, pkcs7Buffer);

                        resolve(signedPdfBytes);
                    } catch (error) {
                        reject(error);
                    }
                })
                .catch(reject);
        });
    }

    async loadPDFData(pdfFile) {
        return new Promise((resolve, reject) => {
            const reader = new FileReader();
            reader.onload = (event) => resolve(event.target.result);
            reader.onerror = (error) => reject(error);
            reader.readAsArrayBuffer(pdfFile);
        });
    }

    async getPDFBytes(pdfData) {
        const pdfDoc = await pdfjs.getDocument({ data: pdfData }).promise;
        return pdfDoc.getData();
    }

    async signPKCS7(pdfBytes, certificate, privateKey) {
        const p7 = forge.pkcs7.createSignedData();
        p7.content = new forge.util.ByteBuffer(pdfBytes);
        p7.addCertificate(certificate);
        p7.addSigner({
            key: privateKey,
            certificate: certificate,
            digestAlgorithm: forge.pki.oids.sha256,
            authenticatedAttributes: [
                { type: forge.pki.oids.contentType, value: forge.pki.oids.data },
                { type: forge.pki.oids.messageDigest },
                { type: forge.pki.oids.signingTime, value: new Date() },
            ],
        });

        p7.sign({ detached: true });

        return forge.asn1.toDer(p7.toAsn1()).getBytes();
    }

    combinePDFAndPKCS7(pdfBytes, pkcs7Buffer) {
        const signedPdfBytes = new Uint8Array(pdfBytes.length + pkcs7Buffer.byteLength);
        signedPdfBytes.set(pdfBytes, 0);
        signedPdfBytes.set(new Uint8Array(pkcs7Buffer), pdfBytes.length);
        return signedPdfBytes;
    }
}

export default new signPDF();
