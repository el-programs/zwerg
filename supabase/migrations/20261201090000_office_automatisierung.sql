-- Zwerg · KI-Firma: Der Produktbereich „Büro-Unterstützung“ heißt jetzt „Office & Automatisierung“.
-- Ersetzt wird nur der Begriff; eure übrigen Texte bleiben unverändert.

update public.ideas set
  offer = replace(offer, $t$Büro-Unterstützung$t$, $t$Office & Automatisierung$t$),
  description = replace(replace(description,
    $t$Büro-Unterstützung (Name noch offen)$t$, $t$Office & Automatisierung$t$),
    $t$### Büro-Unterstützung$t$, $t$### Office & Automatisierung$t$),
  updated_at = now()
where title = $t$KI-Firma$t$;

-- Konkurrenz: bisherigen Bereich umbenennen
update public.idea_competitors c set area = $t$Office & Automatisierung$t$, updated_at = now()
from public.ideas i
where c.idea_id = i.id and i.title = $t$KI-Firma$t$ and c.area = $t$Büro-Unterstützung$t$;

-- Gründungsplan: Prüfpunkt zur Namensfindung als erledigt markieren (Ergebnis nur setzen, wenn noch leer)
update public.idea_steps s set
  status = 'erledigt',
  result = case when s.result = '' then $t$„Office & Automatisierung“ (vorerst)$t$ else s.result end,
  updated_at = now()
from public.ideas i
where s.idea_id = i.id and i.title = $t$KI-Firma$t$ and s.title like $t$Namen für den Bereich „Büro-Unterstützung“%$t$;
