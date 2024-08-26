<template>
  <div class="user-detail">
    <!-- User Header Section -->
    <div class="user-header">
      <img :src="avatar" alt="User Avatar" class="user-avatar" />
      <div class="user-info">
        <h2>{{ user.name || 'Nom non disponible' }}</h2>
        <p class="email">
          <i class="fas fa-envelope"></i> {{ user.email || 'Email non disponible' }}
        </p>
        <p class="status" :class="user.is_active ? 'active' : 'inactive'">
          {{ user.is_active ? 'Actif' : 'Inactif' }}
        </p>
      </div>
    </div>

    
    <div class="user-body">
      <table class="user-details-table">
        <tbody>
          <tr>
            <th>Nom</th>
            <td>{{ user.name || 'Nom non disponible' }}</td>
          </tr>
          <tr>
            <th>Prénom</th>
            <td>{{ user.firstname || 'Prénom non disponible' }}</td>
          </tr>
          <tr>
            <th>Profession</th>
            <td>{{ user.profession || 'Profession non disponible' }}</td>
          </tr>
          <tr>
            <th>Adresse</th>
            <td>{{ user.address || 'Adresse non disponible' }}</td>
          </tr>
          <tr>
            <th>Téléphone</th>
            <td>{{ user.phone || 'Téléphone non disponible' }}</td>
          </tr>
          <tr>
            <th>Type de logement</th>
            <td>{{ user.type_logement || 'Type de logement non disponible' }}</td>
          </tr>
          <tr>
            <th>Lieu d’habilitations</th>
            <td>{{ user.lieu_habilitations || 'Lieu d’habilitations non disponible' }}</td>
          </tr>
          <tr>
            <th>Nature des travaux</th>
            <td>{{ user.nature_travaux || 'Nature des travaux non disponible' }}</td>
          </tr>
          <tr>
            <th>Superficie</th>
            <td>{{ user.superficie || 'Superficie non disponible' }}</td>
          </tr>
          <tr>
            <th>Zone climatique</th>
            <td>{{ user.zone_climatique || 'Zone climatique non disponible' }}</td>
          </tr>
          <tr>
            <th>Date/Heure d’intervention</th>
            <td>{{ user.date_heure_intervation || 'Date/Heure d’intervention non disponible' }}</td>
          </tr>
          <tr>
            <th>Type d’agent</th>
            <td>{{ user.type_agent || 'Type d’agent non disponible' }}</td>
          </tr>
          <tr>
            <th>Contact</th>
            <td>{{ user.contact || 'Contact non disponible' }}</td>
          </tr>
          <tr>
            <th>Signature</th>
            <td><textarea v-model="user.signature" placeholder="Signature non disponible"></textarea></td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="user-actions">
      <button @click="sendEmail" class="btn email-btn">Envoyer Email</button>
      <button @click="editUser" class="btn edit-btn">Modifier</button>
      <button @click="resetPassword(user.email)" class="btn reset-btn">Régénérer mot de passe</button>
      <button @click="deactivateUser(user.id)" v-if="user.is_active" class="btn deactivate-btn">Désactiver</button>
      <button @click="activateUser(user.id)" v-if="!user.is_active" class="btn btn-success">Activer</button>
      <button @click="deleteUser(user.id)" class="btn delete-btn">Supprimer</button>
    </div>



    <div id="composeMailModal" class="modal fade" aria-labelledby="exampleModalLabel" aria-hidden="true">
                <div class="modal-dialog modal-md modal-dialog-centered">
                    <div class="modal-content mailbox-popup">
                        <div class="modal-header">
                            <h5 class="modal-title">Message</h5>
                            <button type="button" data-dismiss="modal" data-bs-dismiss="modal" aria-label="Close"
                                class="btn-close"></button>
                        </div>
                        <div class="modal-body">
                            <div class="compose-box">
                                <div class="compose-content">
                                    <form>
                                        <div class="row">
                                            <div class="col-md-6">
                                                <div class="d-flex mb-4 mail-to">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                                                        class="feather feather-user">
                                                        <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                                                        <circle cx="12" cy="7" r="4"></circle>
                                                    </svg>
                                                    <div class="flex-1">
                                                        <input v-model="params.to" type="email" class="form-control"
                                                            placeholder="To" />
                                                        <span class="validation-text"></span>
                                                    </div>
                                                </div>
                                            </div>

                                            <div class="col-md-6">
                                                <div class="d-flex mb-4 mail-cc">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                        viewBox="0 0 24 24" fill="none" stroke="currentColor"
                                                        stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
                                                        class="feather feather-list">
                                                        <line x1="8" y1="6" x2="21" y2="6"></line>
                                                        <line x1="8" y1="12" x2="21" y2="12"></line>
                                                        <line x1="8" y1="18" x2="21" y2="18"></line>
                                                        <line x1="3" y1="6" x2="3" y2="6"></line>
                                                        <line x1="3" y1="12" x2="3" y2="12"></line>
                                                        <line x1="3" y1="18" x2="3" y2="18"></line>
                                                    </svg>
                                                    <div class="flex-1">
                                                        <input type="text" v-model="params.cc" class="form-control"
                                                            placeholder="Cc" />
                                                        <span class="validation-text"></span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="d-flex mb-4 mail-subject">
                                            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24"
                                                viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                                                stroke-linecap="round" stroke-linejoin="round"
                                                class="feather feather-mail">
                                                <path
                                                    d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z">
                                                </path>
                                                <polyline points="22,6 12,13 2,6"></polyline>
                                            </svg>
                                            <div class="w-100">
                                                <input type="text" v-model="params.title" class="form-control"
                                                    placeholder="Subject" />
                                                <span class="validation-text"></span>
                                            </div>
                                        </div>

                                        <div class="d-flex">
                                            <input type="file" @change="fileEmail" multiple="multiple"
                                                accept="image/*,.zip,.pdf,.xls,.xlsx,.txt.doc,.docx"
                                                class="form-control-file" />
                                        </div>

                                        
                                        
                                        <quill-editor ref="editor" v-model:value="params.description"
                                            :options="editor_options" style="min-height: 200px"
                                            @ready="quillEditorReady($event)"></quill-editor>
                                        

                                    </form>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-default" data-dismiss="modal" data-bs-dismiss="modal"
                                aria-label="Close">Annuler</button>

                            <button type="button" class="btn btn-primary" @click="save_mail('send')"
                                :disabled="btnemail">
                                <span v-if="!btnemail">Envoyer</span>
                                <span v-else>
                                    <span class="spinner-border spinner-border-sm mr-2" role="status"
                                        aria-hidden="true"></span>
                                    Envoi en Cours...
                                </span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
  </div>


  
</template>

<script setup>
import { onMounted, ref } from 'vue';
import { apiClient } from "@/config/api.config";
import { useRoute } from 'vue-router';
import { generatePassword, confirmstatus, confirm,showMessage,is_Active } from '@/services/swal';
import perso from '../../../../public/assets/photos/profil/drag-1.jpeg';
import avatar from '../../../../public/assets/photos/profil/file-preview.png';
const default_data = { id: null, from: 'info@mail.com', to: '', cc: '', title: '', file: null, description: '', blob: null };
const params = ref(default_data);
import { quillEditor } from 'vue3-quill';
import 'vue3-quill/lib/vue3-quill.css';
import '@/assets/sass/apps/mailbox.scss';

const route = useRoute();
const isLoading = ref(false);
const btnemail =ref(false);
const user = ref({
  avatar: "",
  name: '',
  is_active: false,
  firstname: '',
  profession: '',
  address: '',
  phone: '',
  type_logement: '',
  lieu_habilitations: '',
  nature_travaux: '',
  superficie: '',
  zone_climatique: '',
  date_heure_intervation: '',
  type_agent: '',
  email: '',
  password: '',
  passwordConfirmation: '',
  file: null,
  contact: ''
});

const sendEmail = () => {
  composeMailModal.value.show();
};

const editUser = () => {
  alert("Modifier l'utilisateur");
};

const resetPassword = async (email) => {
    const confirmed = await generatePassword('generer mot de passe');
    if (confirmed) {
      try {
        await apiClient.post('/users/generate-password', { email:email });
        showMessage(`Mot de passe a été géneré avec succès`, 'success');
      } catch (error) {
        showMessage(`Erreur lors de la régénération du mot de passe:`, 'warning');
        console.error('Erreur lors de la régénération du mot de passe:', error);
      }
    }
};

const activateUser = async (userId) => {

   const confirmed = await is_Active('Activer');
    if (confirmed) {
        try {
        await apiClient.patch(`/users/${userId}/activate`);
            user.value.is_active = true;
              showMessage(`Compte a été activé avec succès`, 'success');
        } catch (error) {
            showMessage(`Erreur lors de l\'activation de l\'utilisateur`, 'warning');
            console.error('Erreur lors de l\'activation de l\'utilisateur', error);
        }
      
    }


  
};

const deactivateUser = async (userId) => {
     const confirmed = await is_Active('Desactiver');
    if (confirmed) {
        try {
            await apiClient.patch(`/users/${userId}/deactivate`);
            user.value.is_active = false;
                    showMessage(`Compte a été desactivé avec succès`, 'success');

        } catch (error) {
            showMessage(`Erreur lors de la désactivation de l\'utilisateur`, 'warning');
            console.error('Erreur lors de la désactivation de l\'utilisateur', error);
        }
    }


};

const quillEditorReady = (quill) => {
    
    // quillEditorObj.value = quill;
};

const deleteUser = async (item) => {
  const confirmed = await confirm();
    if (confirmed) {
        await apiClient.delete(`/users/${item}`);
        showMessage('Utilisateur a été bien supprimé.', 'success');
    }
};

const fetchClientData = async () => {
  console.log('route.params.id',route.params.id);
  try {
    isLoading.value = true;
    const response = await apiClient.get(`/users/${route.params.id}`);
    Object.assign(user.value, response.data);
    console.log('user.value',user.value);
    isLoading.value = false;
  } catch (error) {
    console.error('Erreur lors de la récupération des données utilisateur:', error);
    isLoading.value = false;
  }
};

const initPopup = () => {
    composeMailModal.value = new window.bootstrap.Modal(document.getElementById('composeMailModal'));

};
onMounted(() => {
   initPopup();
   fetchClientData();
});

const save_mail = async (type) => {
    
    btnemail.value = true;
    try {
        if (!params.value.to) {
            showMessage('l\'adresse e-mail est requise', 'error');
            return true;
        }
        if (!params.value.title) {
            showMessage('L\'Objet est requis', 'error');
            return true;
        }

        if (params.value.file) {
            const [blob] = await Promise.all([
                uploadFile(params.value.file, 'energie/photos/email').catch(error => {
                    
                    return null; // Or handle error differently
                }),
            ]);
            params.value.blob = blob;
        }
        
        const response = await apiClient.post(`/interventions/mailcustomer`, params.value);
        
        showMessage('Mail envoyée Succes.');
        clearFormEmail();
        composeMailModal.value.hide();
    } catch (error) {
        btnemail.value = false;
    }
};
</script>




<style scoped>
.user-detail {
  font-family: Arial, sans-serif;
  padding: 20px;
  max-width: 900px;
  margin: 0 auto;
  background-color: #f9f9f9;
  border-radius: 8px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.user-header {
  display: flex;
  align-items: center;
  border-bottom: 1px solid #ddd;
  padding-bottom: 20px;
}

.user-avatar {
  width: 80px;
  height: 80px;
  border-radius: 50%;
  margin-right: 20px;
}

.user-info {
  flex: 1;
}

.user-info h2 {
  margin: 0;
  font-size: 24px;
}

.user-info .email {
  font-size: 14px;
  color: #666;
  margin-top: 5px;
}

.user-info .status {
  font-size: 14px;
  padding: 5px 10px;
  border-radius: 4px;
  color: #fff;
  margin-top: 5px;
}

.user-info .status.active {
  background-color: #4caf50;
}

.user-info .status.inactive {
  background-color: #f44336;
}

.user-body {
  margin-top: 20px;
}

.user-details-table {
  width: 100%;
  border-collapse: collapse;
}

.user-details-table th,
.user-details-table td {
  padding: 12px;
  text-align: left;
  border-bottom: 1px solid #ddd;
}

.user-details-table th {
  width: 30%;
  background-color: #f2f2f2;
}

.user-details-table td textarea {
  width: 100%;
  height: 80px;
  resize: vertical;
}

.user-actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  gap: 10px;
  margin-top: 20px;
}

.user-actions .btn {
  padding: 10px 20px;
  border: none;
  border-radius: 4px;
  color: #fff;
  cursor: pointer;
  font-size: 14px;
  flex: 1;
  margin-bottom: 10px;
  text-align: center;
}

.email-btn {
  background-color: #2196f3;
}

.edit-btn {
  background-color: #ff9800;
}

.reset-btn {
  background-color: #9c27b0;
}

.deactivate-btn {
  background-color: #f44336;
}

.delete-btn {
  background-color: #607d8b;
}

/* Responsive Styles */
@media (max-width: 768px) {
  .user-header {
    flex-direction: column;
    align-items: center;
    text-align: center;
  }

  .user-avatar {
    margin-right: 0;
    margin-bottom: 15px;
  }

  .user-info h2 {
    font-size: 20px;
  }

  .user-info .email, .user-info .status {
    font-size: 12px;
  }

  .user-actions {
    flex-direction: column;
    gap: 15px;
  }

  .user-details-table th,
  .user-details-table td {
    padding: 10px;
    font-size: 14px;
  }
}

@media (max-width: 480px) {
  .user-header {
    padding-bottom: 15px;
  }

  .user-avatar {
    width: 60px;
    height: 60px;
  }

  .user-info h2 {
    font-size: 18px;
  }

  .user-info .email, .user-info .status {
    font-size: 12px;
  }

  .user-details-table th,
  .user-details-table td {
    font-size: 12px;
    padding: 8px;
  }

  .user-actions .btn {
    font-size: 12px;
    padding: 8px 16px;
  }
}
</style>
