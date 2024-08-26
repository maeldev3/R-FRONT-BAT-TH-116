
<template>
  <div class="permissions-table">
    <div class="permissions-section" v-for="section in sections" :key="section.title">
      <div class="d-flex justify-content-between align-items-center section-header" @click="toggleSection(section)">
        <div class="d-flex align-items-center">
          <i :class="section.expanded ? 'bi bi-folder-minus' : 'bi bi-folder-plus'" class="me-2"></i>
          <h5 class="mb-0">{{ section.title }}</h5>
        </div>
        <button class="btn btn-sm" :class="{ 'btn-primary': section.expanded }">
          <i :class="section.expanded ? 'bi bi-folder-minus' : 'bi bi-folder-plus'"></i>
        </button>
      </div>
      <div v-if="section.expanded" class="section-content">
        <div class="row">
          <!-- Organisez les permissions en paires -->
          <div v-for="(permission, index) in section.permissions" :key="permission.id" class="col-6">
            <div class="permission-item">
              <div class="d-flex justify-content-between align-items-center">
                <span>{{ permission.label }}</span>
                <input type="checkbox" v-model="permission.enabled" />
              </div>
              <!-- Ajoutez une séparation après chaque paire -->
              <div v-if="(index + 1) % 2 === 0" class="w-100"></div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  data() {
    return {
      sections: [
        {
          title: 'Utilisateurs & Groupes',
          expanded: true,
          permissions: [
            { id: 1, label: 'Consulter les autres utilisateurs', enabled: false },
            { id: 2, label: 'Créer/modifier les autres utilisateurs', enabled: false },
            {id:3, label:'Supprimer ou désactiver les autres utilisateurs',enabled:true},     
            {id:4, label:'Créer/modifier ses propres informations utilisateur',enabled:true},          
            {id:5, label:'Modifier son propre mot de passe',enabled:true},          
            {id:6, label:'Exporter les utilisateurs',enabled:true},          
          ],
        },
        {
          title: 'Tiers',
          expanded: false,
          permissions: [
            { id: 1, label: 'Hérité	Consulter les tiers (sociétés) liés à l\'utilisateur', enabled: true },
            { id: 2, label: 'Créer/modifier les tiers (sociétés) liés à l\'utilisateur', enabled: false },
            { id: 3, label: 'Supprimer les tiers (sociétés) liés à l\'utilisateur', enabled: false },
            { id: 4, label: 'Exporter les tiers (sociétés)', enabled: false },
            { id: 5, label: 'Créer/modifier les contacts', enabled: false },
            { id: 6, label: 'Supprimer les contacts', enabled: false },
            { id: 7, label: 'Exporter les contacts', enabled: false },
            { id: 8, label: 'Hérité	Étendre l\'accès à tous les tiers ET leurs objets (pas seulement ceux dont l\'utilisateur est enregistré en tant que commercial). Non effectif pour les utilisateurs externes (toujours limités à eux-mêmes sur les propositions commerciales, commandes, factures, contrats, etc). Non effectif sur les projets (seules s\'appliquent les permissions propres au module projet, et les règles de visibilité et d\'assignation du projet)', enabled: false },
            { id: 9, label: 'Consulter les contacts', enabled: false },
            { id: 10, label: 'Créer/modifier les contacts', enabled: false },
            { id: 11, label: 'Exporter les contacts', enabled: false },
          ],
        },
         {
          title: 'GED',
          expanded: false,
          permissions: [
            { id: 1, label: 'Hérité	Lire/récupérer les documents', enabled: true },
            { id: 2, label: 'Hérité	Soumettre ou supprimer des documents', enabled: false },
            { id: 3, label: 'Administrer les rubriques de documents', enabled: true },
          ],
        }
        ,
         {
          title: 'Propositions commercial',
          expanded: false,
          permissions: [
            { id: 1, label: 'Hérité	Consulter les propositions commerciales', enabled: true },
            { id: 2, label: 'Créer/modifier les propositions commerciales', enabled: false },
            { id: 3, label: 'Supprimer les propositions commerciales', enabled: false },
            { id: 4, label: 'Exporter les propositions commerciales', enabled: false },
          ],
        }
        ,
         {
          title: 'Factures et avoirs',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les factures (et paiements) clients', enabled: true },
            { id: 2, label: 'Créer/modifier les factures clients', enabled: false },
            { id: 2, label: 'Émettre des paiements sur les factures clients', enabled: false },
            { id: 2, label: 'Supprimer les factures clients', enabled: false },
            { id: 2, label: 'Exporter les factures clients, attributs et règlements', enabled: false },
          ],
        }
         ,
         {
          title: 'Libellés/Catégories',
          expanded: false,
          permissions: [
            { id: 1, label: 'Consulter les catégories', enabled: true },
            { id: 2, label: 'Créer/modifier les catégories', enabled: false },
            { id: 3, label: 'Supprimer les catégories', enabled: false },
          ],
        }

        ,
         {
          title: 'API / Web services (services REST)',
          expanded: false,
          permissions: [
            { id: 1, label: 'Générer/modifier la clé API des utilisateurss', enabled: true },
          ],
        }
        ,
         {
          title: 'Produits',
          expanded: false,
          permissions: [
            { id: 1, label: 'Consulter les produits', enabled: true },
            { id: 2, label: 'Créer/modifier les produits', enabled: false },
            { id: 3, label: 'Supprimer les produits', enabled: false },
            { id: 4, label: 'Exporter les produits', enabled: false },
          ],
        }
        ,
         {
          title: ' Services',
          expanded: false,
          permissions: [
            { id: 1, label: 'Consulter les services', enabled: true },
            { id: 2, label: 'Créer/modifier les services', enabled: false },
            { id: 3, label: 'Supprimer les services', enabled: false },
            { id: 4, label: 'Exporter les services', enabled: false },
          ],
        }
        ,
         {
          title: 'Stock',
          expanded: false,
          permissions: [
            { id: 1, label: 'Créer/modifier entrepôts', enabled: true },
            { id: 2, label: 'Supprimer entrepôtss', enabled: false },
            { id: 3, label: 'Consulter les mouvements de stocks', enabled: false },
            { id: 4, label: 'Créer/modifier les mouvements de stocks', enabled: false },
          ],
        }
        ,
         {
          title: 'Interventions',
          expanded: false,
          permissions: [
            { id: 1, label: 'Hérité	Consulter les interventions', enabled: true },
            { id: 2, label: 'Hérité	Créer/modifier les interventions', enabled: false },
            { id: 3, label: 'Supprimer les interventions', enabled: false },
            { id: 4, label: 'Exporter les interventions', enabled: false },
          ],
        }
        ,
         {
          title: 'Codes-barres',
          expanded: false,
          permissions: [
            { id: 1, label: 'Consulter les services', enabled: true },
            { id: 2, label: 'Créer/modifier les services', enabled: false },
            { id: 3, label: 'Supprimer les services', enabled: false },
            { id: 4, label: 'Exporter les services', enabled: false },
          ],
        }
        ,
         {
          title: 'Marque-pages et raccourci',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les marque-pages', enabled: true },
            { id: 2, label: 'Créer/modifier les marque-pages', enabled: false },
            { id: 3, label: 'Supprimer les marque-pages', enabled: false },
          ],
        }
        ,
         {
          title: 'Salaires',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les salaires et leur paiement (les vôtres et ceux de vos subordonnées)', enabled: true },
            { id: 2, label: 'Créer/modifier les salaires et leur paiement', enabled: false },
            { id: 3, label: 'Supprimer les salaires et leur paiement', enabled: false },
            { id: 4, label: 'Lire les salaires et leur paiement de tout le monde', enabled: false },
            { id: 5, label: 'Exporter les salaires', enabled: false },
          ],
        }
        ,
         {
          title: 'Taxes et dépenses spéciales',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les charges fiscales ou sociales et paiement de TVA', enabled: true },
            { id: 2, label: 'Créer/modifier les charges fiscales ou sociales et paiements de TVA', enabled: false },
            { id: 3, label: 'Effacer les charges fiscales ou sociales et paiements de TVA', enabled: false },
            { id: 4, label: 'Exporter les charges fiscales ou sociales', enabled: false },
        ],
        }
        ,
         {
          title: 'Variantes de produits',
          expanded: false,
          permissions: [
            { id: 1, label: 'Read attributes of variants', enabled: true },
            { id: 2, label: 'Lire les attributs des variantes produits', enabled: false },
            { id: 3, label: 'Créer/mettre à jour les attributs des variantes produits', enabled: false },
          ],
        }
        ,
         {
          title: 'Exports de données',
          expanded: false,
          permissions: [
            { id: 1, label: 'Récupérer le résultat d\'un export', enabled: true },
            { id: 2, label: 'Créer/modifier un export', enabled: false },
          ],
        }
        ,
         {
          title: 'DoliExportList',
          expanded: false,
          permissions: [
            { id: 1, label: 'Export list', enabled: true },
          ],
        }
        ,
         {
          title: 'MyList',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les myFields, tabs et menus', enabled: true },
            { id: 2, label: 'Administrer les myFields, tabs et menus', enabled: false },
            { id: 3, label: 'Créer les myFields, tabs et menus', enabled: false },
            { id: 4, label: 'Supprimer les myFields, tabs et menus', enabled: false },
            { id: 5, label: 'Import/export XML des myFields, tabs et menus', enabled: false },
          ],
        }

        ,
         {
          title: 'MyList',
          expanded: false,
          permissions: [
            { id: 1, label: 'Lire les myFields, tabs et menus', enabled: true },
            { id: 2, label: 'Administrer les myFields, tabs et menus', enabled: false },
            { id: 3, label: 'Créer les myFields, tabs et menus', enabled: false },
            { id: 4, label: 'Supprimer les myFields, tabs et menus', enabled: false },
            { id: 5, label: 'Import/export XML des myFields, tabs et menus', enabled: false },
          ],
        }
        ,
         {
          title: 'config',
          expanded: false,
          permissions: [
            { id: 1, label: 'Read objects of Config', enabled: true },
            { id: 2, label: 'Create/Update objects of Config', enabled: false },
            { id: 3, label: 'Delete objects of Config', enabled: false },
          ],
        }
        ,
         {
          title: 'ModuleTechnicien',
          expanded: false,
          permissions: [
            { id: 1, label: 'Read objects of ModuleTechnicien', enabled: true },
            { id: 2, label: 'Create/Update objects of ModuleTechnicien', enabled: false },
            { id: 2, label: 'Delete objects of ModuleTechnicien', enabled: false },
          ],
        }
        ,
         {
          title: 'PlanificationTournees',
          expanded: false,
          permissions: [
            { id: 1, label: 'Read objects of PlanificationTournees', enabled: true },
            { id: 2, label: 'Create/Update objects of PlanificationTournees', enabled: false },
            { id: 1, label: 'Delete objects of PlanificationTournees', enabled: true },
            { id: 2, label: 'Give access to administratives', enabled: false },
            { id: 1, label: 'Give access to Guadeloupe', enabled: true },
            { id: 2, label: 'Give access to Martinique', enabled: false },
            { id: 1, label: 'Give access to Guyane', enabled: true },
            { id: 2, label: 'Give access to Réunion', enabled: false },
            { id: 1, label: 'Give access to planificationtournees if there is only one dept', enabled: true },
          ],
        }
        ,
         {
          title: 'Statistiques',
          expanded: false,
          permissions: [
            { id: 1, label: 'Hérité	Read objects of Statistiques', enabled: true },
            { id: 2, label: 'Create/Update objects of Statistiques', enabled: false },
            { id: 3, label: 'Delete objects of Statistiques', enabled: false },
            { id: 4, label: 'Give access to administratives stats', enabled: false },
            { id: 5, label: 'Give access to Guadeloupe stats', enabled: false },
            { id: 6, label: 'Give access to Martinique stats', enabled: false },
            { id: 7, label: 'Give access to Guyane stats', enabled: false },
            { id: 8, label: 'Give access to Réunion stats', enabled: false },
            { id: 9, label: 'Hérité	Give access to tech stats', enabled: false },
            { id: 10, label: 'Give access to commercial stats', enabled: false },
          ],
        }

      ],
    };
  },
  methods: {
    toggleSection(section) {
      section.expanded = !section.expanded;
    },
  },
};
</script>



<style scoped>
.permissions-table {
  margin: 20px;
}

.permissions-section {
  margin-bottom: 20px;
}

.section-header {
  cursor: pointer;
  padding: 10px;
  border-bottom: 1px solid #dee2e6;
}

.section-content {
  padding: 10px;
  border: 1px solid #dee2e6;
  border-top: none;
}

.permission-item {
  padding: 10px;
  border-bottom: 1px solid #dee2e6;
}

.permission-item:last-child {
  border-bottom: none;
}

.permission-item .d-flex {
  align-items: center;
}

.permission-item input[type="checkbox"] {
  margin-left: auto;
}

.btn-primary {
  background-color: #007bff;
  border-color: #007bff;
}

.btn-sm {
  padding: 0.25rem 0.5rem;
  font-size: 0.875rem;
  border-radius: 0.2rem;
}

.bi {
  font-size: 1.25rem;
}

</style>