
-- 1) véhicules disponibles aujourd'hui ; 

 select * from vehicule v
    where not exists (
    select * from reservation r
    where v.immatriculation = r.immatriculation
    and date_debut <= curdate()
    and date_fin >= curdate()
    and statut!= 'annulee');