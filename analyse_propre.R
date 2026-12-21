# Médicaments cardiovasculaires remboursés en 2025 (Open Medic)
library(readr)
library(dplyr)
library(ggplot2)

om <- read_delim("~/Downloads/OPEN_MEDIC_2025.CSV", delim = ";",
  locale = locale(decimal_mark = ",", grouping_mark = ".",
                  encoding = "CP850"))

cardio <- om %>% filter(ATC1 == "C")

# 1. Âge et sexe

cardio <- cardio %>%
  mutate(
    age_lib = recode(as.character(age), "0" = "0-19 ans",
                     "20" = "20-59 ans", "60" = "60 ans et +", "99" = "Inconnu"),
    sexe_lib = recode(as.character(sexe), "1" = "Hommes",
                      "2" = "Femmes", "9" = "Inconnu")
  )

resume <- cardio %>%
  filter(age != 99, sexe != 9) %>%
  group_by(age_lib, sexe_lib) %>%
  summarise(boites = sum(BOITES), rembourse = sum(REM), .groups = "drop")

resume

ggplot(resume, aes(age_lib, boites / 1e6, fill = sexe_lib)) +
  geom_col(position = "dodge") +
  labs(title = "Boîtes de médicaments cardiovasculaires remboursées en 2025",
       x = "Âge", y = "Millions de boîtes", fill = "Sexe")

ggsave("age_sexe.png", width = 9, height = 6)

# 2. Régions

noms <- c("5"="Outre-mer", "11"="Île-de-France", "24"="Centre-Val de Loire",
          "27"="Bourgogne-Franche-Comté", "28"="Normandie", "32"="Hauts-de-France",
          "44"="Grand Est", "52"="Pays de la Loire", "53"="Bretagne",
          "75"="Nouvelle-Aquitaine", "76"="Occitanie",
          "84"="Auvergne-Rhône-Alpes", "93"="PACA et Corse")

regions <- om %>%
  filter(BEN_REG != 99) %>%
  group_by(BEN_REG) %>%
  summarise(part = 100 * sum(BOITES[ATC1 %in% "C"]) / sum(BOITES)) %>%
  mutate(region = noms[as.character(BEN_REG)])

ggplot(regions, aes(part, reorder(region, part))) +
  geom_col() +
  labs(title = "Part du cardiovasculaire dans les boîtes remboursées (2025)",
       x = "% des boîtes", y = NULL)

ggsave("regions.png", width = 11, height = 6)

# 3. Types de médicaments et montants

types <- cardio %>%
  group_by(ATC2) %>%
  summarise(boites = sum(BOITES), rembourse = sum(REM)) %>%
  arrange(desc(boites))

types

noms_atc <- c(
  C01 = "Traitements du cœur",
  C02 = "Autres antihypertenseurs",
  C03 = "Diurétiques",
  C05 = "Protecteurs des veines et capillaires",
  C07 = "Bêtabloquants",
  C08 = "Inhibiteurs calciques",
  C09 = "Système rénine-angiotensine (tension, cœur)",
  C10 = "Cholestérol et lipides"
)

ggplot(types, aes(boites / 1e6, reorder(noms_atc[ATC2], boites))) +
  geom_col() +
  labs(title = "Médicaments cardiovasculaires remboursés en 2025",
       x = "Millions de boîtes", y = NULL)

ggsave("types.png", width = 10, height = 6)


ggplot(types, aes(rembourse / 1e6, reorder(noms_atc[ATC2], rembourse))) +
  geom_col() +
  labs(title = "Montant remboursé par type de médicament (2025)",
       x = "Millions d'euros", y = NULL)

ggsave("cout.png", width = 10, height = 6)
