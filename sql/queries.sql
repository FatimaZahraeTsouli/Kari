
-- 1) véhicules disponibles aujourd'hui ; 

 select * from vehicule v
    where not exists (
    select * from reservation r
    where v.immatriculation = r.immatriculation
    and date_debut <= curdate()
    and date_fin >= curdate()
    and statut!= 'annulee');


-- 2) réservations d'un client avec modèle et immatriculation ;

 select
    r.ref,
    r.ref_carnet,
    v.modele,
    v.immatriculation,
    r.date_debut,
    r.date_fin
    from reservation r
    join vehicule v
    on v.immatriculation = r.immatriculation
    where ref_carnet = 'C01';


-- chiffre d'affaires par mois ;

 select
    month(date_paiement) as mois,
    sum(montant) as chiffre_affaires
    from paiement
    group by month(date_paiement)
    order by mois;