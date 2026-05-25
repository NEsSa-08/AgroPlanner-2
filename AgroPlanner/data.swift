
import Foundation

struct DataBase {

    // MARK: - Cultivos (45 cultivos)
    static let cultivos: [Cultivo] = [

        // ── Frutas ──────────────────────────────────────────────────────────
        Cultivo(nombre: "Fresa",
                descripcion: "Fruto de temporada, requiere riego constante y suelo ácido bien drenado. Muy apreciada en mercados locales.",
                tiempo: 6, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .fruto, emoji: "🍓",
                mesesSiembra: [2, 3], mesesCosecha: [5, 6, 7, 8]),

        Cultivo(nombre: "Aguacate",
                descripcion: "Árbol frutal de larga vida productiva, típico del sur de México. Prefiere clima cálido con lluvias bien distribuidas.",
                tiempo: 12, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .fruto, emoji: "🥑",
                mesesSiembra: [2, 3], mesesCosecha: [6, 7, 8]),

        Cultivo(nombre: "Plátano",
                descripcion: "Fruta tropical de clima cálido-húmedo. Muy productivo una vez establecido. Base de la alimentación en Tabasco.",
                tiempo: 10, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .fruto, emoji: "🍌",
                mesesSiembra: [2, 3], mesesCosecha: [11, 12]),

        Cultivo(nombre: "Chile",
                descripcion: "Condimento esencial de la gastronomía mexicana. Requiere calor intenso y sol directo varias horas al día.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .fruto, emoji: "🌶️",
                mesesSiembra: [2, 3, 4], mesesCosecha: [5, 6, 7, 8]),

        Cultivo(nombre: "Tomate",
                descripcion: "Fruto versátil y muy usado en cocina mexicana. Necesita soporte, mucho sol y riego regular.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .fruto, emoji: "🍅",
                mesesSiembra: [2, 3, 4], mesesCosecha: [5, 6, 7]),

        Cultivo(nombre: "Mango",
                descripcion: "Rey de las frutas tropicales mexicanas. Árbol robusto que produce abundantemente con calor y sequía breve.",
                tiempo: 12, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .fruto, emoji: "🥭",
                mesesSiembra: [3, 4], mesesCosecha: [5, 6, 7]),

        Cultivo(nombre: "Papaya",
                descripcion: "Fruta tropical de crecimiento rápido. Produce todo el año en climas cálidos. Rica en enzimas digestivas.",
                tiempo: 9, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .fruto, emoji: "🍈",
                mesesSiembra: [2, 3, 4], mesesCosecha: [10, 11, 12]),

        Cultivo(nombre: "Limón",
                descripcion: "Cítrico indispensable en la cocina mexicana. Árbol resistente a la sequía y muy productivo desde el segundo año.",
                tiempo: 12, unidadTiempo: "meses",
                estaciones: [.primavera, .verano, .otono], tipo: .fruto, emoji: "🍋",
                mesesSiembra: [2, 3], mesesCosecha: [6, 7, 8, 9, 10]),

        Cultivo(nombre: "Sandía",
                descripcion: "Cucurbitácea de fruto grande y jugoso. Necesita mucho espacio, sol pleno y calor para endulzar bien.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano], tipo: .fruto, emoji: "🍉",
                mesesSiembra: [3, 4, 5], mesesCosecha: [6, 7, 8]),

        Cultivo(nombre: "Melón",
                descripcion: "Fruto dulce y aromático de clima cálido. Requiere suelo arenoso bien drenado y riegos espaciados.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .fruto, emoji: "🍈",
                mesesSiembra: [3, 4], mesesCosecha: [6, 7, 8]),

        Cultivo(nombre: "Maracuyá",
                descripcion: "Fruta de la pasión tropical, trepadora vigorosa. Rica en vitamina C y muy aromática. Popular en Tabasco.",
                tiempo: 8, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .fruto, emoji: "🟡",
                mesesSiembra: [3, 4], mesesCosecha: [10, 11, 12]),

        Cultivo(nombre: "Guanábana",
                descripcion: "Árbol frutal tropical de sabor exótico. Su pulpa blanca es base de aguas frescas y postres tradicionales.",
                tiempo: 12, unidadTiempo: "meses",
                estaciones: [.verano, .otono], tipo: .fruto, emoji: "🫐",
                mesesSiembra: [3, 4], mesesCosecha: [8, 9, 10, 11]),

        Cultivo(nombre: "Cacao",
                descripcion: "El árbol del chocolate. Requiere sombra parcial y clima húmedo tropical. Cultivo emblema de Tabasco.",
                tiempo: 12, unidadTiempo: "meses",
                estaciones: [.verano, .otono], tipo: .fruto, emoji: "🍫",
                mesesSiembra: [4, 5], mesesCosecha: [9, 10, 11, 12]),

        // ── Verduras ────────────────────────────────────────────────────────
        Cultivo(nombre: "Lechuga Romana",
                descripcion: "Variedad crujiente y nutritiva. Perfecta para ensaladas y tacos. Tolera bien el clima frío.",
                tiempo: 2, unidadTiempo: "meses",
                estaciones: [.primavera, .otono], tipo: .verdura, emoji: "🥬",
                mesesSiembra: [1, 9, 10], mesesCosecha: [3, 4, 11, 12]),

        Cultivo(nombre: "Brócoli",
                descripcion: "Verdura crucífera rica en vitaminas C y K. Prefiere clima frío y bien drenado.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.invierno, .primavera], tipo: .verdura, emoji: "🥦",
                mesesSiembra: [1, 2, 9], mesesCosecha: [3, 4, 5, 11]),

        Cultivo(nombre: "Cebolla",
                descripcion: "Bulbo esencial en la cocina mexicana. Resistente y de bajo mantenimiento. Crece bien en clima templado.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.primavera, .invierno], tipo: .verdura, emoji: "🧅",
                mesesSiembra: [1, 2, 10], mesesCosecha: [4, 5, 6]),

        Cultivo(nombre: "Zanahoria",
                descripcion: "Raíz rica en betacaroteno. Necesita suelo suelto y profundo. Excelente para consumo crudo o cocido.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.primavera, .otono], tipo: .verdura, emoji: "🥕",
                mesesSiembra: [2, 3, 9], mesesCosecha: [5, 6, 11]),

        Cultivo(nombre: "Calabaza",
                descripcion: "Cucurbitácea de gran tamaño. Tanto el fruto como sus flores son comestibles y muy apreciados.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .verdura, emoji: "🎃",
                mesesSiembra: [3, 4], mesesCosecha: [6, 7, 8]),

        Cultivo(nombre: "Chayote",
                descripcion: "Cucurbitácea trepadora muy productiva. Típica del sureste mexicano. Se aprovecha fruto, raíz y hojas.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.verano, .otono], tipo: .verdura, emoji: "🟢",
                mesesSiembra: [3, 4], mesesCosecha: [7, 8, 9, 10]),

        Cultivo(nombre: "Pepino",
                descripcion: "Fruto refrescante de rápido crecimiento. Requiere riego frecuente y tutor para trepar.",
                tiempo: 2, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .verdura, emoji: "🥒",
                mesesSiembra: [3, 4, 5], mesesCosecha: [5, 6, 7]),

        Cultivo(nombre: "Berenjena",
                descripcion: "Fruto tropical de sabor suave. Requiere mucho calor y sol. Muy productiva en clima cálido húmedo.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .verdura, emoji: "🍆",
                mesesSiembra: [2, 3, 4], mesesCosecha: [5, 6, 7]),

        Cultivo(nombre: "Espinaca",
                descripcion: "Hoja rica en hierro y ácido fólico. Prefiere clima fresco y sombra parcial. Ciclo muy corto.",
                tiempo: 6, unidadTiempo: "semanas",
                estaciones: [.invierno, .otono, .primavera], tipo: .verdura, emoji: "🥗",
                mesesSiembra: [1, 2, 10, 11], mesesCosecha: [3, 4, 12]),

        Cultivo(nombre: "Rábano",
                descripcion: "Raíz de ciclo rapidísimo, ideal para principiantes. Perfecto para aprovechar espacios entre cultivos.",
                tiempo: 3, unidadTiempo: "semanas",
                estaciones: [.primavera, .otono, .invierno], tipo: .verdura, emoji: "🔴",
                mesesSiembra: [1, 2, 9, 10, 11], mesesCosecha: [2, 3, 10, 11, 12]),

        Cultivo(nombre: "Nopal",
                descripcion: "Cactácea comestible muy resistente a la sequía. Sus pencas y tunas son alimento básico mexicano.",
                tiempo: 6, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .verdura, emoji: "🌵",
                mesesSiembra: [3, 4, 5], mesesCosecha: [9, 10, 11]),

        // ── Cereales y legumbres ─────────────────────────────────────────────
        Cultivo(nombre: "Maíz",
                descripcion: "Cereal básico de la dieta mexicana. Requiere mucho sol y agua. Base de la milpa chiapaneca.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.verano], tipo: .cereal, emoji: "🌽",
                mesesSiembra: [3, 4, 5], mesesCosecha: [7, 8, 9]),

        Cultivo(nombre: "Frijol Negro",
                descripcion: "Legumbre básica de la dieta chiapaneca. Fija nitrógeno en el suelo. Excelente compañero del maíz.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .legumbre, emoji: "🫘",
                mesesSiembra: [4, 5], mesesCosecha: [7, 8, 9]),

        Cultivo(nombre: "Frijol Bayo",
                descripcion: "Variedad de frijol de textura cremosa y sabor intenso. Muy cultivado en el altiplano mexicano.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .legumbre, emoji: "🟤",
                mesesSiembra: [4, 5], mesesCosecha: [7, 8, 9]),

        Cultivo(nombre: "Arroz",
                descripcion: "Cereal semiacuático básico en la gastronomía del sureste. Requiere suelos arcillosos con buen riego.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.verano], tipo: .cereal, emoji: "🍚",
                mesesSiembra: [4, 5], mesesCosecha: [8, 9, 10]),

        Cultivo(nombre: "Cacahuate",
                descripcion: "Legumbre que fructifica bajo tierra. Muy resistente y nutritiva. Popular en botanas y moles mexicanos.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .legumbre, emoji: "🥜",
                mesesSiembra: [3, 4, 5], mesesCosecha: [7, 8, 9]),

        Cultivo(nombre: "Chícharo",
                descripcion: "Legumbre de clima fresco, muy productiva en temporada de nortes. Rica en proteína vegetal.",
                tiempo: 2, unidadTiempo: "meses",
                estaciones: [.invierno, .primavera], tipo: .legumbre, emoji: "🟩",
                mesesSiembra: [11, 12, 1], mesesCosecha: [1, 2, 3]),

        // ── Hierbas y flores ─────────────────────────────────────────────────
        Cultivo(nombre: "Epazote",
                descripcion: "Hierba aromática tradicional mexicana. Indispensable para frijoles y guisos. Muy fácil de cultivar.",
                tiempo: 1, unidadTiempo: "meses",
                estaciones: [.primavera, .verano, .otono], tipo: .flor, emoji: "🌿",
                mesesSiembra: [3, 4, 5, 9], mesesCosecha: [4, 5, 6, 10, 11]),

        Cultivo(nombre: "Hierbabuena",
                descripcion: "Hierba aromática de uso medicinal y culinario. Crece vigorosamente incluso en maceta. Repele insectos.",
                tiempo: 6, unidadTiempo: "semanas",
                estaciones: [.primavera, .verano, .otono], tipo: .flor, emoji: "🌱",
                mesesSiembra: [2, 3, 9], mesesCosecha: [4, 5, 10, 11]),

        Cultivo(nombre: "Albahaca",
                descripcion: "Hierba aromática mediterránea y tropical. Excelente compañera del tomate. Repele mosca blanca y pulgones.",
                tiempo: 6, unidadTiempo: "semanas",
                estaciones: [.verano, .primavera], tipo: .flor, emoji: "🌿",
                mesesSiembra: [3, 4, 5], mesesCosecha: [5, 6, 7, 8]),

        Cultivo(nombre: "Cilantro",
                descripcion: "Hierba imprescindible en la cocina mexicana. Prefiere clima fresco. Se siembra directo en campo.",
                tiempo: 5, unidadTiempo: "semanas",
                estaciones: [.primavera, .otono, .invierno], tipo: .flor, emoji: "🌿",
                mesesSiembra: [1, 9, 10, 11], mesesCosecha: [2, 3, 11, 12]),

        Cultivo(nombre: "Flor de Naranja",
                descripcion: "Atrae polinizadores y es muy aromática. Ideal para jardines ornamentales y producción de miel artesanal.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .flor, emoji: "🌸",
                mesesSiembra: [2, 3, 4], mesesCosecha: [5, 6, 7]),

        Cultivo(nombre: "Girasol",
                descripcion: "Flor ornamental y oleaginosa. Sus semillas son nutritivas y sus pétalos ahuyentan plagas del huerto.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .flor, emoji: "🌻",
                mesesSiembra: [3, 4, 5], mesesCosecha: [6, 7, 8]),

        Cultivo(nombre: "Lavanda",
                descripcion: "Planta aromática y medicinal. Repele mosquitos y polillas. Muy decorativa en bordes de jardín.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.primavera, .verano], tipo: .flor, emoji: "💜",
                mesesSiembra: [2, 3], mesesCosecha: [6, 7]),

        Cultivo(nombre: "Chaya",
                descripcion: "Arbusto nativo del sureste mexicano. Sus hojas cocidas son ricas en proteína, hierro y calcio.",
                tiempo: 3, unidadTiempo: "meses",
                estaciones: [.verano, .primavera, .otono], tipo: .verdura, emoji: "🌳",
                mesesSiembra: [3, 4, 5], mesesCosecha: [6, 7, 8, 9, 10]),

        // ── Hongos ───────────────────────────────────────────────────────────
        Cultivo(nombre: "Hongo Ostra",
                descripcion: "Hongo comestible de cultivo interior. Crece en paja o aserrín. Listo en pocas semanas tras inoculación.",
                tiempo: 3, unidadTiempo: "semanas",
                estaciones: [.otono, .invierno], tipo: .hongo, emoji: "🍄",
                mesesSiembra: [9, 10, 11, 12], mesesCosecha: [10, 11, 12, 1]),

        Cultivo(nombre: "Hongo Shiitake",
                descripcion: "Hongo medicinal y culinario de alta demanda. Crece en troncos de encino. Valor económico elevado.",
                tiempo: 6, unidadTiempo: "meses",
                estaciones: [.otono, .invierno], tipo: .hongo, emoji: "🍄",
                mesesSiembra: [8, 9], mesesCosecha: [2, 3, 4]),

        Cultivo(nombre: "Hongo Silvestre",
                descripcion: "Hongo de temporada de lluvia. Crece en zonas húmedas y sombrías. Típico de Chiapas en temporada.",
                tiempo: 2, unidadTiempo: "semanas",
                estaciones: [.otono, .verano], tipo: .hongo, emoji: "🍄",
                mesesSiembra: [8, 9, 10], mesesCosecha: [9, 10, 11]),

        // ── Raíces y tubérculos ──────────────────────────────────────────────
        Cultivo(nombre: "Camote",
                descripcion: "Tubérculo dulce muy nutritivo. Resistente a la sequía y de fácil cultivo. Popular en el sureste.",
                tiempo: 4, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .verdura, emoji: "🍠",
                mesesSiembra: [3, 4, 5], mesesCosecha: [7, 8, 9]),

        Cultivo(nombre: "Yuca",
                descripcion: "Tubérculo tropical resistente. Sus raíces son base de tortillas, panes y almidón. Muy cultivada en Tabasco.",
                tiempo: 9, unidadTiempo: "meses",
                estaciones: [.verano, .primavera], tipo: .verdura, emoji: "🟫",
                mesesSiembra: [3, 4], mesesCosecha: [11, 12, 1]),

        Cultivo(nombre: "Jengibre",
                descripcion: "Rizoma aromático y medicinal. Requiere sombra parcial y humedad constante. Alto valor en el mercado.",
                tiempo: 8, unidadTiempo: "meses",
                estaciones: [.verano, .otono], tipo: .verdura, emoji: "🫚",
                mesesSiembra: [3, 4], mesesCosecha: [11, 12]),

        Cultivo(nombre: "Cúrcuma",
                descripcion: "Rizoma de intenso color amarillo con propiedades antiinflamatorias. Compañera del jengibre en el huerto.",
                tiempo: 8, unidadTiempo: "meses",
                estaciones: [.verano, .otono], tipo: .verdura, emoji: "🟡",
                mesesSiembra: [3, 4], mesesCosecha: [11, 12]),
    ]

    // MARK: - Fertilizantes (15)
    static let fertilizantes: [Fertilizante] = [
        Fertilizante(nombre: "Composta",
                     descripcion: "Abono orgánico hecho de restos de comida y jardín. Mejora la estructura del suelo y aporta nutrientes esenciales.",
                     comoHacerlo: "Acumula restos orgánicos (cáscaras, hojas secas, pasto cortado) en capas alternadas de húmedo y seco. Humecta regularmente y voltea cada 2 semanas. Listo en 2–3 meses cuando tenga olor a tierra.",
                     dificultad: 1, calidad: 4, emoji: "🪱"),

        Fertilizante(nombre: "Té de Lombriz",
                     descripcion: "Líquido nutritivo extraído del vermicompost. Excelente para plantas en maceta y trasplantes recientes.",
                     comoHacerlo: "Diluye 1 parte de vermicompost en 10 de agua. Agita bien y deja reposar 24 horas. Cuela con manta de cielo y aplica directamente a la raíz cada 15 días.",
                     dificultad: 2, calidad: 5, emoji: "🫙"),

        Fertilizante(nombre: "Purín de Ortigas",
                     descripcion: "Biofertilizante líquido muy rico en nitrógeno. Ideal para plantas en fase de crecimiento vegetativo.",
                     comoHacerlo: "Macera 1 kg de ortigas frescas en 10 L de agua durante 2 semanas. Cuela y diluye al 1:10 antes de aplicar al pie de las plantas.",
                     dificultad: 2, calidad: 3, emoji: "🌱"),

        Fertilizante(nombre: "Abono Verde",
                     descripcion: "Plantas leguminosas incorporadas al suelo para mejorar su fertilidad de forma completamente natural.",
                     comoHacerlo: "Siembra leguminosas (alfalfa, trébol, chícharo). Cuando florezcan, córtalas y voltéalas al suelo con azadón. Espera 3 semanas antes de plantar.",
                     dificultad: 3, calidad: 3, emoji: "🌿"),

        Fertilizante(nombre: "Fertilizante Mineral",
                     descripcion: "Mezcla de minerales de liberación controlada para cultivos exigentes con altas demandas nutritivas.",
                     comoHacerlo: "Mezcla partes iguales de roca fosfórica, sulfato de potasio y harina de hueso. Aplica 50 g por m² e incorpóralo al suelo antes de plantar.",
                     dificultad: 4, calidad: 3, emoji: "⚗️"),

        Fertilizante(nombre: "Estiércol Bovino",
                     descripcion: "Abono animal de uso ancestral. Aporta materia orgánica y microorganismos benéficos al suelo.",
                     comoHacerlo: "Deja secar el estiércol fresco 3 meses en pila cubierta. Una vez maduro, aplica 3–5 kg por m² mezclándolo con los primeros 15 cm del suelo antes de sembrar.",
                     dificultad: 1, calidad: 3, emoji: "🐄"),

        Fertilizante(nombre: "Bocashi",
                     descripcion: "Abono fermentado de origen japonés adaptado al trópico. Activa la microbiota del suelo de forma rápida.",
                     comoHacerlo: "Mezcla partes iguales de estiércol, tierra, carbón triturado, salvado de arroz y melaza diluida. Voltea diario durante 10 días hasta que alcance temperatura estable.",
                     dificultad: 3, calidad: 5, emoji: "🧪"),

        Fertilizante(nombre: "Ceniza de Madera",
                     descripcion: "Fuente de potasio y calcio de bajo costo. Neutraliza suelos ácidos y repele algunos insectos.",
                     comoHacerlo: "Colecta ceniza de leña sin pinturas ni barnices. Aplica un puño por planta alrededor del tallo sin que toque las hojas. No usar en exceso para no elevar demasiado el pH.",
                     dificultad: 1, calidad: 2, emoji: "🔥"),

        Fertilizante(nombre: "Harina de Hueso",
                     descripcion: "Fertilizante rico en fósforo de liberación lenta. Ideal para estimular el desarrollo radicular y la floración.",
                     comoHacerlo: "Hornea huesos hasta que queden blancos y críticos. Muélelos finamente. Aplica 30 g por planta incorporándolo al suelo durante el trasplante o inicio de temporada.",
                     dificultad: 2, calidad: 3, emoji: "🦴"),

        Fertilizante(nombre: "Biofertilizante de Plátano",
                     descripcion: "Extracto rico en potasio y micronutrientes hecho de cáscaras de plátano. Muy fácil de preparar en casa.",
                     comoHacerlo: "Hierve 5 cáscaras de plátano en 1 L de agua por 15 minutos. Deja enfriar y diluye el líquido en 5 L de agua. Aplica al suelo o foliarmente cada semana.",
                     dificultad: 1, calidad: 2, emoji: "🍌"),

        Fertilizante(nombre: "Sulfato de Magnesio",
                     descripcion: "Corrige deficiencias de magnesio, comunes en suelos ácidos tropicales. Intensifica el color verde de las hojas.",
                     comoHacerlo: "Disuelve 15 g de sulfato de magnesio (sal de Epsom) en 1 L de agua tibia. Aplica como riego o nebulización foliar cada 3 semanas durante la temporada de crecimiento.",
                     dificultad: 2, calidad: 3, emoji: "🧂"),

        Fertilizante(nombre: "Fertirriego de Algas",
                     descripcion: "Estimulante de crecimiento a base de algas marinas. Aporta citoquininas y ácidos húmicos de manera natural.",
                     comoHacerlo: "Diluye 5 ml de extracto comercial de algas en 1 L de agua. Aplica como riego al pie de la planta cada 2 semanas. También funciona como foliante.",
                     dificultad: 2, calidad: 4, emoji: "🌊"),

        Fertilizante(nombre: "Composta de Lombriz",
                     descripcion: "El abono más nutritivo y equilibrado que existe. Mejora textura, aireación y retención de humedad del suelo.",
                     comoHacerlo: "Mantén una lombricomposta con lombrices rojas californianas alimentadas con restos orgánicos. Cosecha el humus cada 3 meses y aplica 200 g por planta mezclado con tierra.",
                     dificultad: 2, calidad: 5, emoji: "🪱"),

        Fertilizante(nombre: "Té de Compost",
                     descripcion: "Fertilizante líquido aireado que activa la vida microbiana del suelo. Alternativa económica al té de lombriz.",
                     comoHacerlo: "Coloca 1 kg de composta madura en una malla dentro de 10 L de agua. Airea con bomba de acuario 24–48 horas. Aplica inmediatamente sin diluir al pie de las plantas.",
                     dificultad: 2, calidad: 4, emoji: "🫖"),

        Fertilizante(nombre: "Purín de Consuelda",
                     descripcion: "Planta acumuladora de potasio y fósforo. Su macerado es uno de los fertilizantes foliares más completos.",
                     comoHacerlo: "Macera 500 g de hojas de consuelda en 5 L de agua durante 3–4 semanas. Cuela y diluye 1:20 para aplicación foliar o 1:10 para riego. Aplica cada 2 semanas.",
                     dificultad: 2, calidad: 4, emoji: "🌾"),
    ]

    // MARK: - Pesticidas (15)
    static let pesticidas: [Pesticida] = [
        Pesticida(nombre: "Jabón de Potasio",
                  descripcion: "Insecticida de contacto suave y biodegradable. No daña a insectos benéficos cuando ya está seco.",
                  comoHacerlo: "Disuelve 10 ml de jabón de potasio puro en 1 L de agua. Aplica con atomizador sobre las plagas, cubriendo envés y haz de las hojas. Repite cada 5 días.",
                  dificultad: 1, efectividad: 2, emoji: "🫧",
                  plagasObjetivo: ["Pulgones", "Mosca blanca", "Cochinillas"]),

        Pesticida(nombre: "Aceite de Neem",
                  descripcion: "Bioplaguicida de origen vegetal con amplio espectro. Actúa como insecticida, fungicida y repelente al mismo tiempo.",
                  comoHacerlo: "Mezcla 5 ml de aceite de neem + 2 ml de jabón neutro en 1 L de agua tibia. Agita bien. Aplica al anochecer para evitar quemaduras en las hojas.",
                  dificultad: 2, efectividad: 5, emoji: "🌰",
                  plagasObjetivo: ["Todo tipo de insectos", "Hongos", "Ácaros", "Nematodos"]),

        Pesticida(nombre: "Caldo Bordelés",
                  descripcion: "Fungicida preventivo clásico a base de sulfato de cobre y cal. Muy efectivo contra enfermedades fúngicas del trópico.",
                  comoHacerlo: "Disuelve 100 g de sulfato de cobre en 5 L de agua. Aparte, disuelve 100 g de cal viva en otros 5 L. Mezcla ambas soluciones muy lentamente. Aplica de inmediato.",
                  dificultad: 3, efectividad: 4, emoji: "🔵",
                  plagasObjetivo: ["Mildiu", "Oidio", "Botritis", "Antracnosis"]),

        Pesticida(nombre: "Extracto de Ajo",
                  descripcion: "Repelente natural con propiedades fungicidas y bactericidas. Inocuo para humanos y fauna benéfica del huerto.",
                  comoHacerlo: "Licúa 5 dientes de ajo en 500 ml de agua. Cuela bien con manta y diluye en 5 L. Aplica en hojas y tallos cada 7 días como preventivo.",
                  dificultad: 1, efectividad: 3, emoji: "🧄",
                  plagasObjetivo: ["Pulgones", "Hongos", "Bacterias"]),

        Pesticida(nombre: "Trampa Amarilla",
                  descripcion: "Trampa adhesiva para monitorear y capturar insectos voladores. Sin químicos ni residuos en el cultivo.",
                  comoHacerlo: "Corta cartón o plástico amarillo (25×20 cm). Cúbrelo con vaselina o pegamento para insectos. Colócalo a la altura de las plantas y cambia cada 2 semanas.",
                  dificultad: 1, efectividad: 2, emoji: "🟡",
                  plagasObjetivo: ["Mosca blanca", "Trips", "Minadores", "Fungus gnats"]),

        Pesticida(nombre: "Chile y Ajo Picante",
                  descripcion: "Repelente de doble acción muy usado en huertos agroecológicos. Ahuyenta insectos y mamíferos pequeños.",
                  comoHacerlo: "Licúa 10 chiles secos + 1 cabeza de ajo + 1 L de agua. Cuela bien. Diluye al 1:5 y aplica alrededor de las plantas y en el follaje cada semana.",
                  dificultad: 1, efectividad: 3, emoji: "🌶️",
                  plagasObjetivo: ["Pulgones", "Chapulines", "Babosas", "Ratones"]),

        Pesticida(nombre: "Bicarbonato de Sodio",
                  descripcion: "Fungicida preventivo y curativo de bajo costo. Muy eficaz contra el oidio en hortalizas y frutales.",
                  comoHacerlo: "Disuelve 1 cucharadita de bicarbonato + unas gotas de jabón en 1 L de agua. Aplica foliarmente cada 5–7 días al inicio de síntomas. Evita las horas de sol intenso.",
                  dificultad: 1, efectividad: 3, emoji: "⬜",
                  plagasObjetivo: ["Oidio", "Botrytis", "Alternaria"]),

        Pesticida(nombre: "Tierra de Diatomeas",
                  descripcion: "Polvo de origen mineral que daña el exoesqueleto de insectos rastreros. No genera resistencia ni residuos.",
                  comoHacerlo: "Espolvorea una capa fina de tierra de diatomeas alrededor del tallo de las plantas y sobre el suelo. Reaplicar después de cada lluvia o riego. Usa cubrebocas al aplicar.",
                  dificultad: 1, efectividad: 4, emoji: "🌫️",
                  plagasObjetivo: ["Babosas", "Hormigas", "Escarabajos", "Ácaros del suelo"]),

        Pesticida(nombre: "Caldo Sulfocálcico",
                  descripcion: "Fungicida e insecticida invernal muy potente. Controla huevos de plagas y enfermedades fúngicas persistentes.",
                  comoHacerlo: "Hierve 3 kg de azufre en polvo + 1.5 kg de cal viva en 10 L de agua durante 1 hora. El líquido resultante de color naranja-rojizo se diluye al 1% antes de aplicar.",
                  dificultad: 5, efectividad: 5, emoji: "🟠",
                  plagasObjetivo: ["Ácaros", "Cochinillas", "Oidio", "Roya"]),

        Pesticida(nombre: "Trampa de Melaza",
                  descripcion: "Trampa de atracción para moscas de la fruta y otros insectos adultos. Reduce la población sin insecticidas.",
                  comoHacerlo: "Mezcla 1 parte de melaza con 9 de agua y un poco de vinagre. Coloca en botellas plásticas perforadas colgadas a la altura del follaje. Cambia cada semana.",
                  dificultad: 1, efectividad: 3, emoji: "🍯",
                  plagasObjetivo: ["Mosca de la fruta", "Palomilla", "Mosca del mediterráneo"]),

        Pesticida(nombre: "Extracto de Cola de Caballo",
                  descripcion: "Fungicida preventivo rico en sílice. Fortalece las paredes celulares de las plantas haciéndolas más resistentes.",
                  comoHacerlo: "Hierve 100 g de cola de caballo seca en 1 L de agua durante 20 minutos. Deja enfriar, cuela y diluye al 1:5. Aplica foliarmente cada semana como preventivo.",
                  dificultad: 2, efectividad: 3, emoji: "🌾",
                  plagasObjetivo: ["Oidio", "Mildiu", "Roya", "Botritis"]),

        Pesticida(nombre: "Bacillus thuringiensis",
                  descripcion: "Bacteria entomopatógena biológica que ataca larvas de mariposas y mosquitos. Inocua para humanos y animales.",
                  comoHacerlo: "Diluye el producto comercial (Bt) según indicaciones del fabricante en agua. Aplica al follaje al atardecer para proteger la bacteria de la radiación UV. Repite cada 7–10 días.",
                  dificultad: 2, efectividad: 4, emoji: "🦠",
                  plagasObjetivo: ["Gusanos del maíz", "Palomillas", "Mosquitos", "Gallina ciega"]),

        Pesticida(nombre: "Aceite de Canela",
                  descripcion: "Fungicida y bactericida aromático. Evita el damping-off en plántulas y controla hongos del suelo.",
                  comoHacerlo: "Mezcla 5 gotas de aceite esencial de canela + 2 ml de jabón neutro en 1 L de agua. Aplica al suelo y a la base del tallo de las plántulas para prevenir pudriciones.",
                  dificultad: 1, efectividad: 3, emoji: "🫙",
                  plagasObjetivo: ["Damping-off", "Fusarium", "Pythium", "Hongos del suelo"]),

        Pesticida(nombre: "Trampas de Feromona",
                  descripcion: "Trampas de captura masiva para plagas específicas. Monitorean y reducen la población de adultos.",
                  comoHacerlo: "Instala el dispensador de feromona sexual dentro de una trampa embudo o sticky a 1 m de altura entre las plantas. Revisa y recambia la feromona cada 4–6 semanas.",
                  dificultad: 2, efectividad: 4, emoji: "🔺",
                  plagasObjetivo: ["Picudo del agave", "Mosca de la fruta", "Polilla del tomate"]),

        Pesticida(nombre: "Caldo Microbiológico",
                  descripcion: "Mezcla de microorganismos eficientes (EM) que controla hongos y bacterias patógenas por competencia.",
                  comoHacerlo: "Activa los EM comerciales con melaza al 1% durante 7 días en envase cerrado. Diluye 1:500 y aplica foliarmente o al suelo cada 15 días durante la temporada.",
                  dificultad: 3, efectividad: 4, emoji: "🧫",
                  plagasObjetivo: ["Hongos foliares", "Bacterias del suelo", "Nematodos"]),
    ]
}
