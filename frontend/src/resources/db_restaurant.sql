-- db_restaurant.billstatus definizione

CREATE TABLE `billstatus` (
  `id_sagra` varchar(5) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `bill_tavolo` varchar(255) DEFAULT NULL,
  `bill_coperti` text DEFAULT NULL,
  `bill_when` varchar(255) DEFAULT NULL,
  `bill_method` varchar(255) DEFAULT NULL,
  `bill_discount` int(11) DEFAULT NULL,
  `bill_delivery` int(11) DEFAULT NULL,
  `bill_total` float DEFAULT NULL,
  `bill_paid` varchar(255) DEFAULT NULL,
  `bill_status` int(11) DEFAULT NULL,
  `TipoCassa` varchar(1) DEFAULT NULL,
  `Nominativo` varchar(50) DEFAULT NULL,
  `bill_note` varchar(200) DEFAULT NULL,
  `idordinelegacy` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`,`bill_id`),
  UNIQUE KEY `billstatus_unique` (`idordinelegacy`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.bookstatus definizione

CREATE TABLE `bookstatus` (
  `id_sagra` varchar(5) NOT NULL,
  `book_id` int(11) NOT NULL,
  `user_id` varchar(20) DEFAULT NULL,
  `book_tavolo` varchar(255) DEFAULT NULL,
  `book_coperti` text DEFAULT NULL,
  `book_when` varchar(255) DEFAULT NULL,
  `book_method` varchar(255) DEFAULT NULL,
  `book_discount` int(11) DEFAULT NULL,
  `book_delivery` int(11) DEFAULT NULL,
  `book_total` float DEFAULT NULL,
  `book_paid` varchar(255) DEFAULT NULL,
  `book_status` int(11) DEFAULT NULL,
  `book_tipocassa` varchar(1) DEFAULT NULL,
  `book_nominativo` varchar(50) DEFAULT NULL,
  `book_phone` varchar(50) DEFAULT NULL,
  `book_note` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`,`book_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.booktable definizione

CREATE TABLE `booktable` (
  `id_sagra` varchar(5) NOT NULL,
  `book_id` int(5) NOT NULL,
  `book_name` varchar(50) NOT NULL,
  `book_day` varchar(10) NOT NULL,
  `book_periodo` int(11) NOT NULL,
  `book_posti` int(3) NOT NULL,
  `book_status` varchar(50) DEFAULT NULL,
  `book_created` varchar(22) NOT NULL,
  PRIMARY KEY (`id_sagra`,`book_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.cart definizione

CREATE TABLE `cart` (
  `user_id` varchar(20) NOT NULL,
  `food_id` varchar(5) NOT NULL,
  `item_qty` int(11) DEFAULT NULL,
  PRIMARY KEY (`user_id`,`food_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.catalogo_sagre definizione

CREATE TABLE `catalogo_sagre` (
  `id_sagra` varchar(5) NOT NULL,
  `descrizione` varchar(255) NOT NULL,
  `desc_prefix` varchar(10) DEFAULT NULL,
  `flgPrenotazioni` tinyint(1) NOT NULL DEFAULT 0,
  `flgTavoli` tinyint(1) NOT NULL DEFAULT 0,
  `flgAsporto` tinyint(1) NOT NULL DEFAULT 0,
  `flgEliminacode` tinyint(1) NOT NULL DEFAULT 0,
  `info` varchar(255) NOT NULL,
  `flgInfo` tinyint(1) NOT NULL DEFAULT 0,
  `numcoda` int(10) unsigned NOT NULL DEFAULT 99,
  `nstartprt` int(10) unsigned NOT NULL DEFAULT 500,
  `linkSito` varchar(100) DEFAULT NULL,
  `StrOrdini` varchar(10) NOT NULL DEFAULT '011',
  `MaskVisibilita` varchar(15) NOT NULL DEFAULT '1111000110',
  `MaskObbligo` varchar(15) NOT NULL DEFAULT '1100000100',
  `flgMenu` tinyint(1) NOT NULL DEFAULT 0,
  `flgForm` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.dayslot definizione

CREATE TABLE `dayslot` (
  `id_sagra` varchar(5) NOT NULL,
  `data` varchar(10) NOT NULL,
  `periodo` varchar(10) NOT NULL,
  PRIMARY KEY (`id_sagra`,`data`,`periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.descperiodi definizione

CREATE TABLE `descperiodi` (
  `periodo` varchar(10) NOT NULL,
  `descperiodo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`periodo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.errors definizione

CREATE TABLE `errors` (
  `id_sagra` varchar(5) NOT NULL,
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `tiposegnalazione` varchar(50) NOT NULL,
  `tipoerr` varchar(50) NOT NULL,
  `descrizione` varchar(500) NOT NULL,
  `telefono` varchar(25) DEFAULT NULL,
  `modello` varchar(25) DEFAULT NULL,
  `os` varchar(25) DEFAULT NULL,
  `versioneos` varchar(25) DEFAULT NULL,
  `browser` varchar(25) DEFAULT NULL,
  `versionebr` varchar(25) DEFAULT NULL,
  `Webkit` varchar(25) DEFAULT NULL,
  `versionewk` varchar(25) DEFAULT NULL,
  `connessione` varchar(100) DEFAULT NULL,
  `err_ora` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`,`id_sagra`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.esauriti definizione

CREATE TABLE `esauriti` (
  `id_sagra` varchar(5) NOT NULL,
  `food_id` varchar(5) NOT NULL,
  `QtaDisponibile` int(10) unsigned NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_sagra`,`food_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.food definizione

CREATE TABLE `food` (
  `id_sagra` varchar(5) NOT NULL,
  `food_id` varchar(5) NOT NULL,
  `food_name` varchar(255) DEFAULT NULL,
  `food_star` varchar(255) DEFAULT NULL,
  `peso_categorie` int(11) DEFAULT NULL,
  `food_price` decimal(10,2) DEFAULT NULL,
  `food_discount` varchar(255) DEFAULT NULL,
  `food_desc` varchar(255) DEFAULT NULL,
  `food_status` varchar(255) DEFAULT NULL,
  `food_type` varchar(255) DEFAULT NULL,
  `food_category` int(11) DEFAULT NULL,
  `food_src` varchar(255) DEFAULT NULL,
  `IdReparto` varchar(1) DEFAULT NULL,
  `FlgDisabled` tinyint(1) DEFAULT 0,
  `FlgValidita` tinyint(1) DEFAULT 0,
  `DataInizioValidita` varchar(10) DEFAULT NULL,
  `DataFineValidita` varchar(10) DEFAULT NULL,
  `FlgPrenotabile` tinyint(1) DEFAULT 0,
  `DataFinePRT` varchar(50) DEFAULT NULL,
  `FlgVariante` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id_sagra`,`food_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.reparti definizione

CREATE TABLE `reparti` (
  `id_sagra` varchar(5) NOT NULL,
  `idReparto` varchar(5) NOT NULL,
  `descReparto` varchar(25) NOT NULL,
  `peso` int(5) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_sagra`,`idReparto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.timeslot definizione

CREATE TABLE `timeslot` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_sagra` varchar(5) NOT NULL,
  `periodo` varchar(10) NOT NULL,
  `ora` varchar(15) NOT NULL,
  `dove` varchar(25) NOT NULL,
  `capacita` int(11) NOT NULL,
  `minPersone` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.tipicassa definizione

CREATE TABLE `tipicassa` (
  `id_sagra` varchar(5) NOT NULL,
  `nome` varchar(25) NOT NULL,
  `lettera` varchar(20) NOT NULL,
  `bgcolore` varchar(10) DEFAULT NULL,
  `txcolore` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`,`nome`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.`user` definizione

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_email` varchar(50) DEFAULT NULL,
  `user_password` varchar(50) DEFAULT NULL,
  `id_sagra` varchar(5) NOT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `authlevel` int(1) NOT NULL DEFAULT 0,
  `confirmed` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `user_user_email_IDX` (`user_email`,`id_sagra`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.billdetails definizione

CREATE TABLE `billdetails` (
  `id_sagra` varchar(5) NOT NULL,
  `bill_id` int(11) NOT NULL,
  `food_id` varchar(5) NOT NULL,
  `item_qty` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`,`bill_id`,`food_id`),
  CONSTRAINT `billdetails_FK` FOREIGN KEY (`id_sagra`, `bill_id`) REFERENCES `billstatus` (`id_sagra`, `bill_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


-- db_restaurant.bookdetails definizione

CREATE TABLE `bookdetails` (
  `id_sagra` varchar(5) NOT NULL,
  `book_id` int(11) NOT NULL,
  `food_id` varchar(5) NOT NULL,
  `item_qty` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_sagra`,`book_id`,`food_id`),
  CONSTRAINT `bookdetails_FK` FOREIGN KEY (`id_sagra`, `book_id`) REFERENCES `bookstatus` (`id_sagra`, `book_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;