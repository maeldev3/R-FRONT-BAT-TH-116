// api/upload.js
import { put } from "@vercel/blob";

export default async function handler(req, res) {
    if (req.method === 'POST') {
        const { fileName, fileContent } = req.body;
        const { url } = await put(fileName, fileContent, { access: 'public' });
        res.status(200).json({ url });
    } else {
        res.status(405).json({ message: 'Method not allowed' });
    }
}
