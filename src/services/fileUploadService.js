// const generateUniqueFileName = (file) => {
//     const timestamp = new Date().getTime();
//     const extension = file.name.split('.').pop(); // Obtenir l'extension du fichier
//     return `${timestamp}_${Math.random().toString(36).substr(2, 9)}.${extension}`;
//   };

import { put,list,del } from '@vercel/blob';
const BLOB_READ_WRITE_TOKEN = import.meta.env.VITE_BLOB_READ_WRITE_TOKEN;


export const uploadFile = async(file,directory='') => {
    const fileName = file.name;
    const filePath = directory ? `${directory}/${fileName}` : fileName;
    const url  = await put(filePath, file, {
    access: 'public',
    token: BLOB_READ_WRITE_TOKEN,
    headers: {
      'Content-Type': 'multipart/form-data', 
    } 
  });
  // const uploadedFileName = this.extractFileName(url);
  // console.log('uploadedFileName',uploadedFileName);

  return url;
}
 
export const listBlobs =async()=>{
  try {
    const response = await list();
    this.blobs = response.blobs;
  } catch (error) {
    console.error('Error listing blobs:', error);
  }
}

const extractFileName=(url)=> {
  return url.substring(url.lastIndexOf('/') + 1, url.indexOf('?'));
}
