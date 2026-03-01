class Maps {
  static const Map<String, Map<String, List<String>>> tunisia = {
    "Ariana": ariana,
    "Béja": beja,
    "Ben Arous": benArous,
    "Bizerte": bizerte,
    "Gabès": gabes,
    "Gafsa": gafsa,
    "Jendouba": jendouba,
    "Kairouan": kairouan,
    "Kasserine": kasserine,
    "Gbeli": gbeli,
    "Mahdia": mahdia,
    "Manouba": manouba,
    "Medenine": mednine,
    "Monastir": monastir,
    "Nabeul": nabeul,
    "Sfax": sfax,
    "Sidi Bouzid": sidiBouzid,
    "Siliana": siliana,
    "Tataouine": tatouine,
    "Tozeur": tozeur,
    "Tunis": tunis,
    "Zaghouan": zaghouane,
    "Kef": kef,
    "sousse": sousse,

  };

  static const Map<String, List<String>> sfax = {
    "Sfax": ["Al-Madina", "Bab Al-Bahr", "Al-Hay Al-Khairi", "Al-Basateen", "Al-Rabdh", "15 Novembre", "Ain Sheikh Rouh", "Al-Hay At-Taawidi", "Markaz Qaddour", "Markaz Al-Basha", "Sidi Abbas", "Muhammad Ali"],
    "Sfax West": ["Markaz Shaker", "Hay Al-Habib", "Sakra", "Al-Alya", "Wadi Ar-Raml", "Al-Huda", "Hay Al-Bahri"],
    "Saqiyat Az-Zeit": ["Saqiyat Az-Zeit", "Markaz Bou Asida", "As-Sadra", "Al-Anas", "Ash-Shihiya", "Taniur", "Sidi Saleh"],
    "Saqiyat Ad-Dayer": ["Saqiyat Ad-Dayer", "Al-Khairiya", "Markaz As-Sabii", "Al-Badarna", "Sidi Mansour", "Hay Bourguiba", "As-Sultaniya", "Markaz Kanayesh"],
    "Sfax South": ["Al-Ain", "Qarmada", "Buzian", "Al-Afaran Ash-Shamaliya", "Al-Khazanat", "Al-Awwabid", "Ayn Al-Mail"],
    "Tina": ["Tina", "Sidi Abid", "Al-Hajeb"],
    "Aqarib": ["Aqarib", "Qarqour", "Boulidiaab", "Al-Mahrouqa", "At-Turba", "Bin Sahloun", "Zalyana", "As-Sghar"],
    "Jebniana": ["Jebniana", "Bataria", "Balch", "Hizq", "Al-Qallajeh", "Al-Ajnaka", "Al-Lawza", "Al-Hawd"],
    "Al-Amira": ["Al-Amira", "Bliyana", "Al-Masatarya", "As-Salam", "Dhera Bin Ziyad", "Boudarbala"],
    "Al-Hansha": ["Al-Hansha", "An-Nasr", "Sidi Hassan Belhaj", "Dukhan", "Bir Ash-Shuba", "Markaz Misbah", "Bir Saleh", "Al-Hijara", "Al-Jawada"],
    "Manzil Shaker": ["Manzil Shaker", "Bou Jarbou", "Majel Ad-Daraj", "Bir Al-Malouli", "Bashka", "Bouthadi", "Al-Baq'a Al-Bayda", "Al-Awdanah", "Tilil Al-Ajla", "Al-Ashash", "Al-Haj Qasim", "Sha'lab"],
    "Al-Ghurayba": ["Al-Ghurayba", "Al-Manar", "Al-Hashishina Ash-Shamaliya", "Al-Hashishina Al-Janubiya", "Ash-Shalal"],
    "Bir Ali Ben Khalifa": ["As-Sidirat Ash-Shamaliya", "As-Sidirat Al-Janubiya", "Wadaran Ash-Shamaliya", "Wadaran Al-Janubiya", "Wadi Ash-Sheikh", "Al-Qandul", "Sidi Zaher", "Sidi Ali Bil'abed", "Al-Abaraj", "Bouslim", "Bir Ali Ben Khalifa", "An-Nador"],
    "As-Sukhira": ["Sabiha", "Al-Khadra", "Nawal", "As-Sukhira", "Al-Qunaitira", "Sidi Muhammad", "Al-Hamada"],
    "Al-Mahras": ["Al-Mahras", "Al-Mahras Al-Janubiya", "Ash-Shafar", "Sidi Ghrib", "Aitha Ash-Shalaya", "As-Samara"],
    "Kerkennah": ["Al-Attaya", "Ar-Ramlah", "Sidi Faraj", "Mileta", "Al-Kalabin", "An-Najat", "Ash-Sharqi", "Al-Qantara", "Al-Qaratin", "Awlad Qasim"]
  };
  
//beja

  static const Map<String, List<String>> beja = {
    "Béja Nord": ["Béja", "Mzarâ", "Ksar Bardo", "Zouabi", "El Manar", "La Kasbah", "Azra", "Ghyria", "El Minshar", "Ksar Mezouar", "Bouhzem", "Nekkachia", "Gharaba", "Aïn Sultan"],
    "Béja Sud": ["Sidi Faraj", "El Houari", "Maqoula", "Hammam Sayala", "Sidi Ismaïl", "El Makhshabia", "Sidi Sehili", "Zouagha", "Mestouta"],
    "Amdoun": ["Zahra Médine", "Zahra Médine Sud", "Fraijia", "El Ghorfa", "Ramadhnia", "Maghraoua", "Sabah", "Majales", "El Hamra", "Ghezia", "Malek", "Tarrahouni", "El Qoussa", "El Jouza"],
    "Nefza": ["Nefza Est", "Nefza Ouest", "Ouachtata", "Kef Ennegro", "Zouaraâ", "Bouznah", "Maqtaa Hadid", "Ballif", "Jebel Eddis", "Fatnassa", "Ghiadha", "Zaga", "Tebaba", "Oued El Maâden", "Jmila", "Dhahirat"],
    "Teboursouk": ["Teboursouk Ville", "Aïn Karma", "Manshia", "Dougga", "Rihane", "Aïn Melliti", "Fedan Essouk", "Aïn El Hammam", "Aïn Jamela", "Bir Ettouta"],
    "Tibar": ["Tibar", "Djeba", "Aïn Eddfali", "Nechima"],
    "Testour": ["Testour", "Ibn Zaydoun", "Cité 26 Février", "Mazouga", "Zeldaou", "Ouled Salama", "Essloukiya", "Aïn Younes", "Sakhira", "Oued Ezzarga", "Sidi Abdelaziz", "Sidi Amer"],
    "Kebar": ["Kebar", "El Qamrati", "Qaram", "Dour Ismail", "Bir El Aach", "Khenigat Eddehan", "Kechab", "Cheikh El Wediane"],
    "Medjez El Bab": ["Medjez El Bab Ville", "Medjez El Bab Sud", "Sidi Médine", "El Ksar", "El Héri", "Touqaber", "Chouach", "Sidi Nasr", "Sidi Ahmed Jdidi", "Qrayât", "Haidous", "El Mwatiss", "Qraych El Oued", "Sidi Erraïs"]
  };
  
  //jendouba 

  static const Map<String, List<String>> jendouba = {
    "Jendouba": ["Zgadia", "Jendouba Sud", "En Nour", "Saâda", "El Malga", "Ettataouar", "Souq Essabt", "El Aitha", "Aïn Karima", "Maâla", "Jrif", "Azima"],
    "Jendouba Nord": ["El Ferdous", "El Hédi Ben Hussein", "Ezzouhour", "El Khadhra", "Es Souani", "Bulla Regia", "Zatfoura", "Chemtou", "Eddeir", "Souq El Jomaa"],
    "Bou Salem": ["Bou Salem Nord", "Bou Salem Sud", "Roumani", "Brahmi", "El Marja", "Bir El Akhdar", "El Kodia", "El Manqouch", "Sidi Obeid"],
    "Tabarka": ["Tabarka", "Errihane", "El Hamdiya", "El Hammam", "Aïn Essobh", "Enadhour", "Melloula", "Aïn El Mennoussi"],
    "Aïn Draham": ["Aïn Draham Ville", "Aïn Draham Al Ahwaz", "Ouled Sedra", "El Atatafa", "El Homrane", "Ettbaaniya", "El Khmairiya", "Seloul", "Errouighi", "Taqma", "Aïn Essalem", "Oued Ezzan"],
    "Fernana": ["Fernana", "Oued Ghrib", "Rabiaa", "Ouled Mofda", "El Qouaidia", "Beni M'tir", "Qouloub Etthiran", "Qouloub Etthiran Nord", "Hidhaïl", "El Aadhir", "El Jawawda", "Aïn El Biya", "Bou Hertema", "Halima", "Sidi Ammar"],
    "Ghardimaou": ["Ghardimaou", "Ghardimaou Nord", "El Maâden", "Errekha", "Aïn Sultan", "Ouachtata", "Edoura", "Essriya", "Fergoussan", "Faj Houssein", "El Marassen", "El Qalâa"],
    "Oued Meliz": ["Oued Meliz Est", "Oued Meliz Ouest", "Eddkhaylia", "Hkim Nord", "Hkim Sud"],
    "Balta Bouaouane": ["Asila", "Ghazala", "El Awadha", "El Baladia", "Ech Chouwala", "Beni Mohamed", "Es Semrane", "Balta", "Abdel Jabbar", "Bouaouane", "Oued Kassab", "Bou Laâba"]
  };
  
  //elkef
  
  static const Map<String, List<String>> kef = {
    "Le Kef Ouest": ["Oued Erremel Nord", "Oued Erremel Sud", "El Houwarith Sud"],
    "Le Kef Est": ["Ech Charfiyeen", "Ben Ainin", "El Houwarith Nord", "Ez Zafran", "Oued Es Souani", "Oued Es Souani Sud", "Dyr El Kef", "Hached"],
    "Nebeur": ["Nebeur", "Sarkouna", "Tel El Ghazlan", "Sidi Khiar", "Mellag", "Bahra", "Sidi Meddine", "El Ksar", "Echettatla"],
    "Touiref": ["Touiref", "Melala", "Eddhiyab", "Oueljet Essedra"],
    "Sakiet Sidi Youssef": ["Sakiet Sidi Youssef", "Es Sfaia", "Aïn Mazer", "Jradou", "Ferchan", "Aïn El Karma", "Sidi Rabah", "Ettabia"],
    "Tajerouine": ["Tajerouine Nord", "Tajerouine Sud", "Aïn El Abaar", "Cité Bourguiba", "Sidi Mtir", "Ennajah", "Sidi Abdelbasset", "Jezza", "El Haoudh", "Menzel Salem", "Borj Eddiwane", "Qarn Halfaya"],
    "Kalaat Snan": ["Kalaat Snan", "Bou Jaber", "Es Safsaf", "Mezita", "El Falta", "Sedd El Khir", "Aïn Snan", "El Hmima", "El Mahjouba"],
    "Kalaat Khasba": ["Kalaat Khasba", "Hentaia", "Sidi Ahmed Salah", "Enadhour"],
    "Jrissa": ["Jrissa Centre", "Jrissa Nord", "Jrissa Sud", "Besriyana", "Fajj Ettamer", "Ennaayem"],
    "Kasra": ["Kasra", "Aïn El Qosayba", "Bano", "El Lawata", "Aïn Fadhil", "Ezzitouna"],
    "Dahmani": ["Dahmani", "Dahmani Nord", "Ez Zouarine", "Tharmada", "Obeida", "Aba", "El Medina", "Sidi Berkat Nord", "Sidi Berkat Sud"],
    "Sers": ["Sers Nord", "Sers Sud", "Cité Ennour", "Bou Slaia", "El Arbess", "El Marja", "El Abaar", "El Abaar Est", "El Aas"]
  };
  
  //seliana
  
  static const Map<String, List<String>> siliana = {
    "Siliana Nord": ["Siliana Ville", "Siliana Nord", "El Arab", "Jama", "Mssouj", "El Joui", "El Khlassa", "Aïn Edissa"],
    "Siliana Sud": ["Siliana Sud", "Marj El Mokaddem", "Es Safina", "Sidi Morshed", "Sidi Mansour", "Sidi Hamada", "Sejja", "Oulad Zannak", "El Qabel"],
    "Bouarada": ["Ahwaz Bouarada", "Bouarada", "Ftis", "Hanshir Errouman", "Sidi Abdennour", "Tarf Echemmâ"],
    "Gaâfour": ["Gaâfour Est", "Gaâfour Ouest", "El Akhawet", "Aïn Zrig", "Ahwaz Nord", "Ahwaz Sud", "El Aqssab"],
    "El Aroussa": ["El Aroussa", "Boujlida", "Ermil", "Msarata", "Sidi Ayed"],
    "Le Krib": ["Le Krib Nord", "Le Krib Sud", "Eddekhania", "Hammam Biyada Nord", "Hammam Biyada Sud", "Borj El Massoudi Nord", "Borj El Massoudi Sud"],
    "Bourouis": ["Bourouis Nord", "Bourouis Sud", "Ettreisha", "El Abbassi", "Aïn Achour", "Station Le Krib"],
    "Makthar": ["Makthar Nord", "Makthar Sud", "Sayar", "El Qarâa", "Bazz", "Beni Hazem", "Ras El Ouali", "Es Seddine", "Ech Chouarnia", "Sand El Haddad", "Es Soualem"],
    "Rouhia": ["El Hbabsa Nord", "El Hbabsa Sud", "El Jmilet", "Es Smirat Nord", "Es Smirat Sud", "El Mssahla", "El Haria", "Rouhia", "El Hmima", "Bouajila"],
    "Kesra": ["Kesra", "El Hammam", "El Mansoura Nord", "El Mansoura Sud", "Bou Abdallah", "El Karia Nord", "El Karia Sud", "El Fodoul", "El Louza"],
    "Bargou": ["Bargou", "Ahwaz Bargou", "Oulad Faraj", "Sidi Saïd", "Aïn Ferna", "Aïn Bousaadia", "Ed Derija", "El Bahrine"]
  };
  
  //Kairouan
  
  static const Map<String, List<String>> kairouan = {
    "Kairouan Nord": ["El Ansar", "El Jamaa Nord", "El Jamaa Sud", "El Qiblia Nord", "El Jeblia Nord", "El Jeblia Sud", "El Manshiya", "El Aghaliba", "El Batten", "Dhraâ Ettammar", "El Matbesseta", "El Ghabet"],
    "Kairouan Sud": ["El Mansoura Nord", "El Mansoura Sud", "El Qiblia Sud", "Merg El Lil", "Rekkada", "Zroudh", "Ettebban", "Oulad Nahar", "El Khazazia", "El Mekhsouma", "Ennebch", "Zaafrana", "El Khadhra", "El Hammam", "Briket El Argoub"],
    "Ech Chbika": ["Ech Chbika", "El Jawawda", "El Awamria", "Er Rouissate", "Abida", "Sidi Ali Ben Salem", "Hemad", "El Karma"],
    "Es Sbikha": ["Es Sbikha Centre", "Aïn Boumra", "El Friouat", "Sidi Messaoud", "Ed Dkhila", "Eddhriâat", "El Qfai", "El Alem", "El Qatifa", "El Oueitha", "Sisseb", "Ech Chorfaa", "Ech Chaqqafia", "Serdiana", "Oued El Kheriouâ"],
    "Oueslatia": ["Maârouf", "Oueslatia Est", "Oueslatia Ouest", "El Manzil", "Jebel Serj", "Zaghdaoud", "Jebel Errihane", "Oued El Qsab", "El Bahaïer"],
    "Haffouz": ["Haffouz Centre", "Khit El Oued", "Oued El Jebbes", "Aïn El Beydha", "El Hofia", "Ech Chrichira", "Tarza Sud", "Oulad Khalfallah"],
    "El Alâa": ["El Alâa", "El Messaïd", "El Qotter", "Masyouta El Hanachir", "Masyouta Ennegaz", "Sayada Nord", "Sayada Sud", "Oulad Omar", "Tarza Nord"],
    "Hajeb El Ayoun": ["Hajeb Centre", "Ahwaz Hajeb", "Ech Chouachi", "Es Sarja", "El Qantara", "El Hedaya", "El Ghouiba", "Oued El Hajal", "Er Rahima"],
    "Nasrallah": ["Nasrallah Centre", "Ahwaz Nasrallah", "El Menara", "El Kebara", "El Brikat"],
    "Ech Cherarda": ["Ech Cherarda", "Bir El Helou", "Oulad Farjallah Sud", "Ech Chraïtia Sud", "El Qosour"],
    "Bouhajla": ["Bouhajla Centre", "Ahwaz Bouhajla", "Jouhina Sud", "Jouhina Nord", "El Qotitir", "Oulad Achour", "El Fath", "Oulad Farjallah Nord", "Ennasr", "Bir Mssikine", "El Mouissat", "Bir Boussari", "Ech Chraïtia Nord", "Ech Chouamekh"],
    "Aïn Jloula": ["Jebel Oueslat", "Aïn Jloula"],
    "Menzel Mehiri": ["El Hmayedat", "El Fejij", "Ettouila"]
  };
  
  //sidibouzid
  
  static const Map<String, List<String>> sidiBouzid = {
    "Sidi Bouzid Ouest": ["Sidi Bouzid", "Sidi Bouzid Sud", "En Nour", "Sidi Bouzid Ouest", "Sidi Salem", "El Hechria", "El Friou", "Es Seddaqia", "Oum El Adham 1", "Oum El Adham 2", "Ettouila", "En Nasr"],
    "Sidi Bouzid Est": ["Ahwaz", "Benour", "Faïdh", "Es Souda", "El Amra", "El Mkarim", "El Mkarim Est", "El Aqqla", "Aïn Rbaw", "El Hania Abazid", "Qarat Hadid", "Ez Zitouna"],
    "Jelma": ["Jelma Est", "Jelma Ouest", "Ez Zirig", "Selta", "Zaghmar", "Ghdhir Ez Zitoun", "Batn El Ghazal Sud", "Batn El Ghazal Nord", "El Adhla", "El Hmima", "El Abyadh"],
    "Sbiba Oulad Asker": ["Es Sebala", "El Amra", "Es Sadd", "Mghila", "El Ouyoun"],
    "Bir El Hafey": ["Bir El Hafey", "El Mouhammedia", "El Qasr", "Bir Amama", "El Mzara", "Es Salama", "Wargha", "Rahhal", "Bir Bousbia"],
    "Sidi Ali Ben Aoun": ["Sidi Ali Ben Aoun", "Er Rabta", "Es Sahla", "El Waara", "Ibrahim", "El Mansoura Est", "Oulad El Mansoura Ouest"],
    "Menzel Bouzaiane": ["Menzel Bouzaiane", "En Nawamer", "Qallal", "El Khrchef", "El Khrouba", "El Omria", "El Omran"],
    "Meknassy": ["El Jbass", "El Ghris Ouest", "Mche", "Meknassy Est", "Meknassy Ouest", "Meknassy Nord", "Ez Zawara", "El Mabrouka", "En Nasr"],
    "Souk Jedid": ["Souk Jedid", "Ghriaouès", "El Qsaira", "Seguedal", "Er Rmilia", "Oulad El Faleh", "Ez Zafzaf", "Bir Badr"],
    "Mazzouna": ["Mazzouna", "El Founi", "Bouhedma", "El Ghris Est", "El Khobna", "Ed Douara", "El Khwi", "El Besbas", "Es Sadd"],
    "Regueb": ["Regueb", "Qasr El Hammam Est", "Goulab", "Er Redaa", "Er Redaa Est", "Bou Dinar", "Qasr El Hammam Ouest", "Qabrar", "Rayhana", "Es Sekba", "Ferch Ghrib", "Oulad Aouni"],
    "Essaïda": ["Essaïda Nord", "Essaïda Sud", "Essaïda Est", "El Khchem Est", "El Khchem Ouest"],
    "Oulad Haffouz": ["Oulad Haffouz", "Edh Dhouibate Sud", "Sidi Khleif", "El Hania", "Kassouda", "El Mbarekia", "Ech Chouachnia", "Sidi El Lafi", "Edh Dhouibate Nord"]
  };
  
  //Kasserine
  
  static const Map<String, List<String>> kasserine = {
    "Kasserine Nord": ["En Nour Est", "En Nour Ouest", "El Bassatine", "El Khadhra", "El Aarich", "Bou Laâba"],
    "Kasserine Sud": ["El Oueija", "Bou Lehijate", "Maqdoudach", "Bou Zguem", "Sidi Hrath", "Ed Deghra"],
    "Ezzouhour": ["Ezzouhour Est 1", "Ezzouhour Est 2", "Ezzouhour Ouest 1", "Ezzouhour Ouest 2", "Ezzouhour Ouest 3", "Ezzouhour Ouest 4"],
    "Hassi El Ferid": ["Hassi El Ferid", "El Hchaïm", "Khenqat Ej Jazya", "Es Sloum", "El Kamour"],
    "Sbeitla": ["Sbeitla", "Hay Essourour", "Semmama", "Er Rkhmat", "El Qana", "Ed Douleb", "Ech Charaiâ", "Mechreq Esh Shams", "El Ouesâia", "El Khadhra", "El Athar", "Ez Mezraâ", "El Qarâa El Hamra", "El Qasr"],
    "Sbiba": ["Sbiba", "Ahwaz", "Oued El Hatab", "Ibrahim Ezzahar", "Ain Ziyan", "Et Themadh", "Ain El Khmaysia"],
    "Jedeliane": ["Jedeliane", "Faj Tarebh", "Ain El Hmadenia", "Mahrza", "Ain Oum Ej Jdour"],
    "El Ayoun": ["El Ayoun", "El Qarine", "El Berek", "El Bouajer", "Touche", "Ain Esselsla"],
    "Thala": ["Thala Est", "Thala Ouest", "Ed Dechra", "Ain El Jadida", "Bermagna", "Oued Errach", "Ej Joue", "El Hmad", "Zalfan", "Bou El Ahnesh", "Sidi Mohamed", "Oueljet Eddhel", "Ech Chafii"],
    "Haïdra": ["Haïdra", "Ettabbaqa", "El Mekimen", "El Ajrad", "Es Seri", "Ain Ed Defla"],
    "Foussana": ["Foussana", "Foussana Ahwaz", "Khammouda Nord", "Khammouda Sud", "Oulad Mahfoudh", "Afrane", "El Meziraâ", "El Adhira", "El Hazza", "El Brika", "Bou Driaas", "Ain Ej Jnen", "Er Rtybat"],
    "Feriana": ["Feriana", "El Arq", "El Ahwach", "Es Sakhirat", "El Arar", "Hanachi", "Qaret Ennaam", "Bou Shebka", "Oum Ali", "Bouhia", "Tlebet", "Abdeladhim"],
    "Majel Belabbes": ["Majel Belabbes Nord", "Majel Belabbes Sud", "Oum El Aqsab", "En Nadhour", "Hnchir Oum El Khir", "Soula", "Qrouâ Ej Jdira"]
  };
  
  //gabes
  
  static const Map<String, List<String>> gabes = {
    "Gabès Ville": ["La Zone 1", "La Zone 2", "La Zone 3", "La Zone 4", "Chett Sidi Abd Essalam"],
    "Gabès Ouest": ["Er Remathi", "Bouchma", "En Nahal", "El Jaoula", "Chennani Nord", "Chennani Est", "Chennani Ouest"],
    "Gabès Sud": ["Tablabo", "Sidi Abi Labbaba", "Zrig Edkhilania", "La Zone 5", "Meddou", "Limawa", "El Amazir"],
    "Ghannouch": ["Ghannouch Est", "Ghannouch Ouest", "Ghannouch Sud", "Ghannouch Nord"],
    "Matmata 1": ["Matmata Nord", "Matmata Sud", "Wadherf Nord", "Wadherf Sud", "El Akariat", "El Hicha", "El Meida"],
    "Monastir El Habib": ["Oued El Zaytoun", "El Fajij", "El Mahmala", "Es Saki", "Rabiâ Wael", "Zqratta", "Monastir El Habib"],
    "Hamma": ["La Zone Nord", "El Qasr", "La Zone Est 1", "La Zone Est 2", "La Zone Qibli", "Farhat Hached", "Chanchou", "El Bahayr", "Bashima El Bourj", "Bashima El Qalb", "Bouatchoush", "Habib Thamer", "La Zone Ouest"],
    "Matmata 2": ["Matmata", "Tchin", "Temzert"],
    "Matmata Nouvelle": ["Matmata Nouvelle", "Haddaj", "Ez Zarwa", "Beni Issa", "Beni Zeltoun"],
    "Mareth": ["Mareth", "Mareth Nord", "Sidi Etouati", "Ez Zarkine", "Ayoune Ez Zarkine", "Warefin", "Ez Zarat", "El Allaya", "Aram", "Ktana", "Zrig El Ghendri"],
    "Dkhila Toujan": ["Toujan", "Zemrten", "Ain Tonin", "Dkhila Toujan"]
  };
  
  //mednine
  
  static const Map<String, List<String>> mednine = {
    "Medenine Nord": ["Beni Ghazil", "2 Mai", "Medenine Ouest", "20 Mars", "Medenine Nord", "Oum Ettamer Ouest", "Oum Ettamer Est", "Koutine"],
    "Medenine Sud": ["Medenine Sud", "Medenine Est", "El Laba", "Hassi Omar", "Wadi Es Seder", "Hassi Medenine", "Derghoulia", "Es Sweitir", "Omra El Jdida", "Bougarra"],
    "Beni Khadash": ["Beni Khadash", "Rahala", "El Dekhila", "Warjegin", "Wadi El Khail", "Zaghaya", "El Bniya", "El Fajij", "El Manzala", "Zemour", "El Hamimiya", "El Bahira", "El Qasr El Jdida"],
    "Ben Guerdane": ["Ben Guerdane Nord", "Ben Guerdane Sud", "As Siyaha", "Jamila", "El Moammarat", "El Aamaria", "Et Tabbai", "El Warassnia", "Jalal", "El Nefatia", "Es Shehbaniya", "Sharab Er Rjal"],
    "Jerjis": ["Jerjis", "2 Mars", "Et-Taher Sfar", "El Jdariya", "El Bsatine", "Es Souihil", "Wadi Et-Tiyab", "Hassi El Jarbi", "Khoui El Ghadir", "Hammadi", "Hicham El Hammadi", "El Gherabat", "El Krouibis", "Hammadi Boutefaha", "El Aqla", "Shamakh"],
    "Djerba Houmet Essouk": ["Tawrit", "Boumellal", "El Jawami", "Fato", "Mazraia", "Sedghian", "El Walagh", "Es Sawani", "Er Riyad", "El Hashan", "Mellita"],
    "Djerba Midoun": ["Midoun", "Arko", "El Mahboubin", "Beni Maqil", "Sedouikch", "El Mai", "Ribana"],
    "Djerba Ajim": ["Ajim", "El Khannasa", "Mazran", "Gellala", "Wadi Ez Zbib", "El Qara"],
    "Sidi Makhlouf": ["Sidi Makhlouf", "El Kharin", "El Maghrawia", "El Jarf", "El Bdawi", "Omra", "El Raqouba Est", "El Drajawa", "El Raqouba Ouest", "El Ghbay", "El Qasba"]
  };
  
  //gafssa
  
  static const Map<String, List<String>> gafsa = {
    "Gafsa Nord": ["Qatis", "Er Rahiba", "Er Rahiba Sud", "Qusur El Ikhwa", "El Mtkidas", "El Faj", "Manzel Mimoun"],
    "Sidi Ayash": ["Sidi Ayash", "Sidi Ayash Est", "El Amaymya", "Manzel El Qamoudi", "El Qarya", "Es Souinitra"],
    "El Qasr": ["El Qasr", "El Qasr Est", "Lala", "Hay Hached", "Omra", "El Matar"],
    "Gafsa Sud": ["Gafsa Ville", "Gafsa Est", "Hay Es Sourour", "El Assala", "Sidi Ahmed Zarrouk", "Wadi Eillu", "El Moulai", "Hay En Nour", "Hay El Shabab", "El Aqila", "Kaf Derbi", "El Nador"],
    "Om El Arayess": ["Om El Arayess Centre", "Om El Arayess El Mahatta", "El Shnoufiya", "Es Sweitir", "Ed Douara"],
    "Sidi Boubaker": ["Sidi Boubaker", "Om El Aqssab"],
    "Redayf": ["Redayf Centre", "Redayf Nord", "Redayf Sud", "Redayf El Mahatta", "Tabdit"],
    "Metlaoui": ["Metlaoui Centre", "Metlaoui El Mahatta", "Es Sqi El Qibli", "Hay El Amal El Gharbi", "Hay El Amal El Sharqi", "Mazira", "Wadi El Arta", "El Maqroun", "El Thalja", "Risha En Naam"],
    "El Muzila": ["El Muzila Centre", "El Hay El Aamali", "Sohaib", "Es Sqi"],
    "El Gattar": ["El Gattar El Gharbi", "Erts", "El Gattar El Sharqi", "El Anq", "Es Sakat", "Bir Saad"],
    "Belkhir": ["El Aayasha", "Belkhir", "Et Talh El Sharqi", "Et Talh El Gharbi", "Jbila El Wasat", "Oulad El Hajj"],
    "Es Sended": ["Es Sended Nord", "Es Sended Sud", "Majora", "Aleim"],
    "Sanos": ["Sanos", "El Jdida", "Abd Es Sadiq"]
  };
  
  //tozeur
  
  static const Map<String, List<String>> tozeur = {
    "Tozeur": ["Msaghouna", "Az Zubda", "Al Hibaila", "Al Hwadif", "Al Qitna", "Ras Edh Dharaa Hala", "Al Izdihar", "Hay El Matar", "Ash Shabia", "Al Hadr"],
    "Dekah": ["Dekah Nord", "Dekah Sud", "Sab' Abbar", "Al Mahasen", "Bouhhelal", "Daghoms"],
    "Tameghza": ["Tameghza", "Chibika", "Midas", "Ayn El Karma", "Fum El Khnika", "Ramitha"],
    "Nefta": ["Ach-Chafi'i Ash-Sharif", "Ghrat Juwan", "Al Waha", "As Sanni", "Al Ayoun", "At-Tahrir", "Al Asil", "Al Khadr Ben Hussein"],
    "Hazoua": ["Hazoua", "Hatam", "Ayn Oulad El Ghrissi"],
    "Hamma El Jerid": ["Al Hamma", "Shakmo", "An-Namlats"]
  };
  
  //tatouine
  
  static const Map<String, List<String>> tatouine = {
    "Tataouine Nord": ["An-Nazha", "At-Tadamun", "An-Nasr", "Wadi Al-Qamh", "Bouroumet", "Tallet", "Wadi Al-Ghar", "Al-Maouna", "Az-Zahra", "Qatoufa", "Khatima", "As-Saada", "Al-Qala'a Ash-Sharqiya", "Al-Qala'a Al-Gharbiya", "Bani Bilal"],
    "Tataouine Sud": ["Tataouine Al-Madina", "Tataouine Al-Olya", "Al-Mzoturiya Ash-Shamaliya", "Al-Mzoturiya Al-Janoubiya", "Gargar", "Hay Al-Barr", "Qasr Al-Muqabala", "Chnini Al-Jadida", "Chnini", "Ad-Douirat", "Al-Masrab", "Ar-Raqba", "Ras Al-Wadi", "Bir Al-Thalathin", "Bani Baraka-Tunekt"],
    "As-Semmar": ["Kershaw", "As-Semmar", "Al-Ghriyani"],
    "Al-Bir Al-Ahmar": ["Al-Bir Al-Ahmar Ash-Sharqiya", "Al-Bir Al-Ahmar Al-Gharbiya", "As-Sand", "Al-Arqoub", "Qaraqir", "Al-Madina", "Al-Basatin"],
    "Ghamrassen": ["Ghamrassen", "Al-Waha", "Az-Zuhur", "Al-Qardab", "Al-Farsh", "Qarmasa", "Qasr Al-Haddada", "Al-Madina Al-Jadida", "Qasr Al-Murabitin", "Wadi Al-Khayl"],
    "Dhiba": ["Dhiba Ash-Sharqiya", "Dhiba Al-Gharbiya"],
    "Ramada": ["Ramada Ash-Sharqiya", "Ramada Al-Gharbiya", "Nakrief", "Kanbout", "Bir Amr", "Burj Al-Khadra", "Maghna"],
    "Bani Mahira": ["Qasr Mahira", "Bani Mahira Ash-Sharqiya", "Qasr Aoun", "Al-Marra", "Ar-Rahash"]
  };
  
  //gbeli
  
  static const Map<String, List<String>> gbeli = {
    "Qibli Al-Janoubi": ["Qibli Al-Janoubi", "Bazma", "Jemna Ash-Shamaliya", "Jemna Al-Janoubiya", "Bashla", "Jarsin", "Al-Bilaydat", "Bani Muhammad", "Janoura"],
    "Qibli Ash-Shamali": ["Qibli Ash-Shamaliya", "Qibli Ash-Sharqiya", "Al-Mansoura", "Ar-Rabita", "Tanbar", "Limaks-Estiftemiya", "Talmin", "Tanbib", "Saydan", "Al-Qattaya"],
    "Souq Al-Ahad": ["Al-Manshiya", "Bou Abdullah", "Umm As-Sama'a", "Az-Zawiya", "Bashri", "Fatnasa", "Naqa"],
    "Douz Ash-Shamali": ["Douz Ash-Sharqiya", "Al-Abadala", "Al-Qalaa", "Al-Awina Ash-Shamaliya", "Al-Awina Al-Janoubiya"],
    "Douz Al-Janoubi": ["Douz Al-Gharbiya", "Al-Adhara", "Ghalisiya", "Nawil Ash-Shamaliya", "Nawil Al-Janoubiya"],
    "Al-Fawar": ["As-Sabriya Al-Gharbiya", "As-Sabriya Ash-Sharqiya", "Gharib", "Bashni Ad-Darajine", "Ghaydima"],
    "Rajim Matouk": ["Rajim Matouk", "Al-Matrooha"]
  };
  
  //tunis
  
  static const Map<String, List<String>> tunis = {
    "Carthage": ["Sidi Bou Said", "Amilcar", "Carthage Byrsa", "Carthage Beach", "Yasmina", "Mohamed Ali"],
    "Medina": ["Medina", "Hafsia", "Bab El-Benat", "Souq En-Nahhas", "Souq Al-Aswaq", "Bab El-Manara", "Turbat El-Bay", "Az-Zarari'a", "Sidi Ali Azouz", "At-Tawfiq", "As-Sabbaghine", "Sidi Bou Mendil"],
    "Bab Bhar": ["Bab El-Bahr", "El-Hadaiq", "Lac de Tunis", "Monji Slim", "Habib Thamer", "Tayeb El-Meheri", "Hadi Chaker", "Sidi El-Bahri"],
    "Bab Souika": ["Trinja", "Bab El-Khadra", "Bab Saadoun", "Bourj Zouara", "Bab El-Asal", "El-Halfawin", "Bab Souika", "Bab Sidi Abdel Salam", "Az-Zawiya Al-Bakriya", "Hammam Erremmi", "Sidi El-Jabali"],
    "El Omrane": ["El Omrane", "El Jebel El-Ahmar", "Hayy Az-Ziatin", "Ras At-Tabya", "Bir Atiq", "Wadi Es-Sebai"],
    "El Omrane Al-Alaa": ["Hayy Ben Khaldoun 1", "Ramana", "Hayy Ben Khaldoun 2", "Hayy Ben Khaldoun 6", "Hayy Al-Intilaka", "El Omrane Al-Alaa", "An-Nassim", "Ahmed Talili", "As-Sidiq"],
    "At-Tahrir": ["At-Tahrir 1", "At-Tahrir 2", "At-Tahrir 3", "At-Tahrir Al-A'la", "El-Hadiqa"],
    "El Manzeh": ["Ghura Juwan", "El Manzeh", "El-Fath", "El-Manar", "El-Manar(1)"],
    "Hayy El Khadra": ["Hayy El Khadra", "Khair Eddine Pacha", "Hayy El-Hadaiq", "Hayy As-Salam", "Ali Belhawan", "Farhat Hachad", "Ash-Sharqiya", "El-Buhaira"],
    "Bardo": ["Bardo", "Bardo Ash-Shamali", "Bardo Al-Janoubi", "El-Hadiqa", "Boushoucha", "Al-Iqama At-Tayiba", "Khezndar", "Al-Fath", "Qasr As-Sa'id", "Qasr As-Sa'id 2", "Al-Bassatin", "As-Sa'ada", "Qasr Al-Bartal", "Ibn Sina"],
    "Sijoumi": ["Hayy Hilal", "Ali Belhawan", "An-Najah", "Hayy Ash-Shuhada", "Bir A'niyba", "Al-Mala'sin"],
    "Az-Zuhur": ["Az-Zuhur", "Az-Zuhur 4", "As-Sa'ada", "As-Samaran", "Hayy At-Tayaran", "Bash Hanaba"],
    "El Harariyah": ["El Harariyah", "Az-Zuhur 5", "Al-Aqba", "Al-Aqba Al-A'la", "Ghadir Al-Qilla", "Al-Anatith", "Al-Fala", "Tariq Bin Ziyad", "Az-Zahruni"],
    "Sidi Hussein": ["Bourj Shakir", "Al-Jiara", "Sidi Hussein", "25 Jouiliya", "14 Janvier", "20 Mars", "Attar", "Birin", "Mughira Inzal"],
    "El Wardiya": ["El Wardiya", "Bouqutfa", "At-Taher Safar", "Hayy Al-Izdihar", "Hayy Mohamed Ali", "Sidi Belhassen"],
    "Al-Kabariyya": ["Al-Kabariyya(1)", "Al-Kabariyya(2)", "Al-Kabariyya(3)", "Al-Kabariyya(4)", "Hayy An-Nour", "Ibn Sina(1)", "Ibn Sina(2)", "Al-Murouj(2)"],
    "Sidi El-Bachir": ["Sidi El-Bachir", "Sidi Mansour", "Miq'al Az-Zayem", "Farhat Hachad", "Abu El-Qasim Ash-Shabi", "As-Sayyida El-Munobia"],
    "Jebel Jloud": ["Sidi Fathallah", "Ali Bash Hanba", "Al-Qarjouma", "Hayy Al-Fath", "As-Sabkha", "Al-Afran", "Jebel Jloud"],
    "Halq El Wadi": ["Halq El Wadi", "Halq El Wadi Casino", "Khair Eddine", "Tayeb El-Meheri", "Hayy As-Salama"],
    "El Kram": ["El Kram Ash-Sharqi", "Ar-Riyadh", "Al-Buhaira", "Sidi Faraj", "El Kram Al-Gharbi", "Sidi Omar", "Al-Bir Al-Hlou"],
    "El Marsa": ["El Marsa Ash-Shati", "El Marsa Al-Madina", "El Marsa El-Hadaiq", "El Marsa Ar-Riyadh", "Ar-Ramila", "El Marsa Al-Muntazah", "Gammarth", "Gammarth Al-‘Ulya", "Sidi Daoud", "Al-Bahr Al-Azraq"]
  };
  
  //ariana
  
  static const Map<String, List<String>> ariana = {
    "Ariana City": ["Ariana Al-Jadida", "Ariana Al-‘Ulya", "Ariana Al-Madina", "Al-Manzeh 5", "Al-Manzeh 6", "At-Ta'mir", "Yasmina", "An-Nasr 1", "An-Nasr 2"],
    "Sokra": ["Sokra", "Dar Fadal", "Al-Bassatin", "Chatrana", "Bourj Al-Wazir", "An-Nassim", "At-Ta'mir 5"],
    "Raoued": ["Jaafar", "An-Nakhilat", "Al-Madina Al-Fadhila", "Al-Ghazala", "Raoued", "Bourj At-Tawil", "Sidi Omar Bou Khatywa"],
    "Kalaat El-Andalous": ["Kalaat El-Andalous", "Kalaat El-Andalous Al-Gharbi", "Qantara Benzert", "Bouhnesh", "Al-Hisyan", "An-Nahli"],
    "Sidi Thabet": ["Sidi Thabet", "Bajawa", "Monji Slim", "Sebala Ben Ammar", "Sharafesh"],
    "Hayy Ettadhamen": ["Hayy Ettadhamen", "Ibn Khaldoun", "9 Avril", "18 Janvier", "2 Mars", "Monji Slim", "At-Tadhamen 4", "Abu Al-Qasim Ash-Shabi", "Khair Eddine Pacha"],
    "El Mnihila": ["El Mnihila", "Ar-Rafaha", "An-Nasr", "Al-Bassatin", "15 Octobre"]
  };
  
  //mannouba
  
  static const Map<String, List<String>> manouba = {
    "Manouba": ["Manouba", "Manouba Al-Wusta", "Sidi Omar", "Denden", "Qasr As-Said", "Denden Al-Janubi"],
    "Wadi El-Lail": ["Wadi El-Lail", "As-Saida", "Ar-Riyadh", "Hayy Al-Ward", "An-Najat", "Sanhaja", "Al-Qabba'a"],
    "Tebourba": ["Tebourba", "Al-Ansarin", "Adh-Dhikila", "Al-Milaha", "Ahwaz Tebourba", "Ar-Raja'a", "Ash-Shuwaiki"],
    "Al-Battan": ["Al-Battan", "Bourj At-Toumi", "Al-Maherin", "Al-Aroussiya"],
    "Al-Jadida": ["Al-Jadida", "Al-Jadida Hachad", "Shawat", "Al-Mansoura", "Az-Zahira", "Al-Habibiya"],
    "Al-Mornaghiya": ["Al-Mornaghiya", "Al-Mornaghiya Ash-Shamaliya", "20 Mars", "Bourguiba", "Al-Fajja", "Sidi Ali Al-Hattab", "Hamim", "Al-Bassatin"],
    "Bourj El-Amri": ["Bourj El-Amri", "Manzel Al-Habib", "Bourj An-Nour", "Al-Musaideen"],
    "Douar Hicher": ["Douar Hicher", "Khalid Ibn Al-Walid", "Hayy Ar-Riyadh", "Hayy An-Naseem", "Hayy Ash-Shabab"]
  };
  
  //nabeul
  
  static const Map<String, List<String>> nabeul = {
    "Nabeul": ["Aswaq", "An-Nour", "Bir Shalouf", "Napolis", "Al-Hadayeq", "Al-Hadi Chaker"],
    "Dar Chaabane El Fehri": ["Dar Chaabane", "Al-Fahri", "Al-Freinin", "Amron"],
    "Bani Khair": ["Bani Khair", "Diar Ben Salem", "Al-Ma'moura", "Al-Somaa", "Al-Hilfaa"],
    "Qurba": ["Bani Ayash", "Qarat Sasi", "Diar Al-Hajjaj", "Qurba Ash-Sharqiya", "Qurba Al-Gharbiya", "Tazarka", "Boujreida", "Bouldine"],
    "Manzel Temim": ["Al-Wudyan", "Al-Raineen", "Bani Abdul Aziz", "As-Saqaliba", "Ali Al-Bahlawan", "At-Tayyib Al-Mahiri", "Manzel Har", "Asfour", "Al-Zidin"],
    "Mida": ["Tafloun", "Al-Mida", "Fartouna", "Um Dhuwail", "Lubna", "Al-Qarshin"],
    "Kelibia": ["Wadi Al-Khatf", "Malloul", "Azmour", "Kelibia Ash-Sharqiya", "Kelibia Al-Gharbiya"],
    "Hammamet Al-Ghazaz": ["Hammamet Al-Ghazaz", "Dar Al-Oloush", "Harat Ash-Sha'ara", "Wazdra"],
    "Al-Hawariya": ["Al-Hawariya Al-Jawfiya", "Al-Hawariya Al-Qibliya", "Sahib Al-Jabal Al-Jawfiya", "Sahib Al-Jabal Al-Qibliya", "Boukhrim", "Tazgran Ash-Sharqiya", "Tazgran Al-Gharbiya", "Zawiyat Al-Muqayis"],
    "Takelsa": ["Wadi Al-Abid", "Bir Zit", "Al-A'rima", "Takelsa Al-Jawfiya", "Takelsa Al-Wusta"],
    "Suleiman": ["Al-Mirisa", "Ash-Sharifat", "Bouchray", "Suleiman", "Suleiman Al-Janubi"],
    "Manzel Bouzelfa": ["Damus Al-Haja", "Ar-Rahma", "Manzel Bouzelfa Al-Jawfiya", "Manzel Bouzelfa Al-Qibliya", "Manzel Bouzelfa Al-Gharbiya"],
    "Bani Khaled": ["Bani Khaled Al-Jawfiya", "Bani Khaled Ash-Sharqiya", "Bani Khaled Al-Qibliya", "Zawiyat Al-Jadidi", "Al-Qubba Al-Kabira", "Bir Drassen"],
    "Qarembaliya": ["Funduq Al-Jadid", "Samaash", "Niano", "Turki", "Khankat Al-Hajjaj", "Qarembaliya Ash-Sharqiya", "Qarembaliya Al-Gharbiya", "Jabal Tarif", "Ain Tabarnuq"],
    "Bou'arqoub": ["Sidi Az-Zaher", "Al-Mashrouha", "Burg Hafidh", "Bou'arqoub Al-Jawfiya", "Bou'arqoub Al-Qibliya", "Bali", "Al-Khrouba"],
    "Hammamet": ["Sidi Al-Jadidi", "Al-Atrash", "Bir Burqiba", "Baraka As-Sahil", "Yasmin Hammamet", "Hammamet Al-Jawfiya", "Hammamet Ash-Sharqiya", "Hammamet Al-Gharbiya", "Al-Mirazqa"]
  };
  
  //ben Arous
  
  static const Map<String, List<String>> benArous = {
    "Ben Arous": ["Ben Arous Ash-Sharqiya", "Hayy Ibn Arfa", "Al-Mahiri", "Ben Arous Al-Gharbiya", "Sidi Ben Arous", "Hayy Al-Iskan"],
    "New City": ["Al-Madina Al-Jadida 1", "Al-Madina Al-Jadida 2", "Sidi Misbah", "Al-Yasminat", "Ar-Rabita"],
    "Mourouj": ["Mourouj 1", "Mourouj 3", "Mourouj 4", "Mourouj 5", "Bir Al-Qas'a", "Farhat Hachad"],
    "Hammam Al-Anf": ["Hammam Al-Anf Al-Madina", "Hammam Al-Anf Al-Madina 2", "Hammam Al-Anf Boukornine", "Farhat Hachad", "Hammam Al-Anf Al-Mal'ab", "Hayy Muhammad Ali"],
    "Hammam Chott": ["Bir Al-Bay", "Burg As-Sidriya", "Hammam Al-Chott"],
    "Boumehll Al-Bassatin": ["Boumehll", "Al-Bassatin", "Al-Bassatin Al-Gharbiya", "Shalah"],
    "Zahra": ["Zahra Al-Madina", "Hayy Al-Habib", "18 Janvier", "Burg Al-Wazir"],
    "Rades": ["Rades Al-Madina", "Rades Al-Milaha", "Al-Tayyib Al-Mahiri", "Rades Ramada", "Mongi Slim", "Rades Al-Ghaba", "Rades Melian", "Nobo"],
    "Mogrine": ["Mogrine Al-Ulya", "Mogrine Ar-Riyadh", "Jawhara", "Manzel Mabrouk", "Mogrine Shaker", "Mogrine Shaker 2", "Sidi Rzeiq", "Sidi Rzeiq 2"],
    "Mohamedia": ["Mohamedia", "Mongi Slim", "Hayy As-Sa'ada", "Hayy An-Naseem", "Sidi Faraj"],
    "Fouchana": ["Fouchana", "Hayy Al-Mustaqbal", "Al-Hadab", "Al-Maghira", "Na'ssan", "Shabda", "Douar Al-Housh"],
    "Mornag": ["Mornag", "Mornag Al-Gharbiya", "Al-Khalidiya", "Az-Zawiya", "Jabal Ar-Rasas", "Sidi Salem Al-Qarsi", "Al-Kubouti", "Ain Raqad", "Al-Qanna", "Sidi Sa'id", "As-Salam", "Ar-Risala", "Udhina", "Al-Qusaybi"]
  };
  
  //Bizerte
  
  static const Map<String, List<String>> bizerte = {
    "Bizerte North": ["Hassan Al-Nouri", "Al-Habib Boukhtifa", "Al-Kornich", "Al-Madina", "Sheikh Idris", "Al-Qanal", "Boubaker Bakir", "Ain Mariam", "Al-Habib Al-Haddad", "Al-Mu'tamar", "Al-Hanaa", "15 October", "Jazirat Jalta"],
    "Jarzouna": ["Jarzouna Al-Gharbiya", "Jarzouna Al-Sharqiya", "Jarzouna Al-Shamaliya", "Jarzouna Al-Janubi"],
    "Bizerte South": ["Taskrayya", "Farhat Hachad", "Marinisa", "Hishir", "Sidi Amer", "Al-Lawata", "Bab Matar", "Hayy Al-Jalaa", "Al-Masida", "Sidi Ahmed"],
    "Sijnen": ["Sijnen", "Al-Ma'aliya", "Al-Ababisa", "Al-Hashashina", "Al-Sahabna", "Sidi Mashriq", "Amaden", "Al-Mushariqa"],
    "Joumine": ["Awlad Ghanem", "Al-Saman", "Al-Shanana", "Tahent", "Kaf Ghrab", "Balrais", "Al-Tawajniya", "Bazzina", "Ruwaha"],
    "Mateur": ["Mateur", "Ahwaz Mateur", "Mateur Al-Janubiya", "Hayy Al-Nasr", "Nafat", "Hayy Al-Sadaqa", "Tarqash", "Arab Majour", "Bahiya", "Bumkhayla"],
    "Ghazala": ["Ghazala", "Al-Arab", "Al-Dawawda", "Hishad", "Awlad Al-May", "Sidi Issa", "Ruqab", "Bujrayr", "Sidi Mansour"],
    "Manzel Bourguiba": ["Al-Najah 1", "Al-Najah 2", "Qubtna 1", "Qubtna 2", "Hayy Al-Thawra", "Al-Madina", "Al-Shalaghmiya", "Hayy Al-Hada'iq"],
    "Tinja": ["Tinja", "Qanqla", "Al-Za'arur"],
    "Utique": ["Utique", "Utique Al-Jadida", "Al-Basbasia", "Al-Huwaid", "Al-Mabtuh", "Ain Ghalal", "Sidi Osman", "Bash Hanaba"],
    "Ghar Al-Milh": ["Ghar Al-Milh", "Bajo", "Aujja", "Al-Zawawin"],
    "Manzel Jemil": ["Manzel Jemil Ash-Sharqiya", "Manzel Jemil Al-Gharbiya", "Manzel Abdul Rahman Ash-Sharqiya", "Manzel Abdul Rahman Al-Gharbiya", "Al-Azeib"],
    "Al-Alya": ["Sidi Ali Ash-Shabab", "Al-Alya Ash-Shamaliya", "Al-Alya Al-Janubiya", "Al-Khitamin"],
    "Ras Jebel": ["Ras Jebel Ash-Shamaliya", "Ras Jebel Al-Janubiya", "Matlin", "Matlin Al-Gharbiya", "Sounen", "Rifraf", "Al-Qarya"]
  };
  
  //zaghouane
  
  static const Map<String, List<String>> zaghouane = {
    "Zaghouan": ["Zaghouan Al-Madina", "Zaghouan Al-Shamaliya", "Zaghouan Al-Janubiya", "Bir Halima", "Maqrin", "Jemila", "Al-Aitha", "Ain As-Sabun", "Wadi Az-Zait"],
    "Az-Zreba": ["Al-Jawf Al-Sharqiya", "Al-Jawf Al-Gharbiya", "Az-Zreba Al-Hammam Al-Janubiya", "Az-Zreba Al-Hammam Al-Shamaliya", "Az-Zreba Al-Qarya", "Bousheir", "Jradou", "Ain Al-Batria"],
    "Bir Mashriqa": ["Bir Mashriqa", "Bir Mashriqa Al-Mahatta", "Dalail Al-Arous", "Samnja", "Jabal Al-Wasat", "Ain As-Safsaf", "Bousha", "Ain Askar"],
    "El-Fahs": ["Ahwaz El-Fahs", "Jougar", "Bir Maqra", "Um Al-Abwab", "Awlad Az-Zawabi", "Al-Fahs", "Al-Droua", "Al-Ghrifat", "Bint Saydan", "Al-Amaim Ash-Shamaliya", "Al-Amaim Al-Janubiya", "Wadi Al-Khudra", "Tlal As-Salhi"],
    "Nadhour": ["Nadhour", "Ain Al-Batum", "Sawar", "Bir Ash-Shawash", "Sogas"],
    "Swaaf": ["Swaaf Al-Sharqiya", "Swaaf Al-Gharbiya", "Al-Hamira", "Al-Dhaghafila Ash-Sharqiya", "Al-Dhaghafila Al-Gharbiya"]
  };
  
  //sousse
  
  static const Map<String, List<String>> sousse = {
    "Sousse Al-Madina": ["Boujaafar", "Al-Madina", "Ali Al-Belhawan", "Mohamed Maarouf", "Khezama"],
    "Az-Zawiya Al-Qusaiba Ath-Thrayat": ["Zawiyat Sousse", "Qusaiba Sousse", "Ath-Thrayat"],
    "Sousse Ar-Riyadh": ["Az-Zohour", "Hayy Ar-Riyadh", "Hammam Maarouf"],
    "Sousse Jawhara": ["Wadi Baliban", "Sahloul", "Hachad", "Al-Hadi Chaker", "Bouhsina", "Mohamed Al-Qoroui"],
    "Sousse Sidi Abd Al-Hamid": ["At-Tayyeb Al-Mahiri", "Ibn Khaldoun", "Qusaiba Ash-Shatt", "Sidi Abd Al-Hamid"],
    "Hammam Sousse": ["Al-Madina", "El-Kantaoui", "Bir Moussa", "Sahloul", "Al-Ghrabi"],
    "Akouda": ["Akouda Ash-Sharqiya", "Akouda Al-Gharbiya", "Chott Mariem", "Chott Ar-Rumman", "Al-Faqa'iya", "At-Tantana"],
    "Al-Qal'a Al-Kubra": ["Al-Jaraba", "Az-Za'arana Al-Gharbiya", "Az-Za'arana Al-Sharqiya", "Awlad Mohamed", "As-Sadd Al-Gharbi", "Baloum"],
    "Sidi Bou Ali": ["Sidi Bou Ali", "As-Sadd Al-Qabli", "As-Sadd Al-Jawfi", "Ash-Shouisha", "Wirma", "Manzel Al-Mahatta", "Al-Mahadhba"],
    "Hergla": ["Hergla", "Al-Aryabat", "As-Souih"],
    "An-Nefida": ["An-Nefida", "Al-Firada", "Qarimit Ash-Sharqiya", "Qarimit Al-Gharbiya", "Ash-Shaqarniya", "Awlad Abdullah", "Takrouna", "Manzel Fatih", "Al-Qarsi", "Ain Madhakar", "Heishr", "Manzel Dar Blaw'ar", "Marabit Hachad"],
    "Bouficha": ["Bouficha", "Wadi Al-Khroub", "Sidi Khalifa", "As-Safha", "Sidi Said", "Ain Ar-Rahma", "Al-Mithalyth", "As-Salloum", "Sidi Matar"],
    "Kandahar": ["Kandahar", "Al-Bir Al-Jadid", "Al-Ballama", "Al-Bashashma", "Awlad Al-Abed", "Al-Qamata", "Awlad Amer"],
    "Sidi Al-Hani": ["Sidi Al-Hani Al-Markaziyya", "Sidi Al-Hani Al-Gharbiya", "Sidi Al-Hani Al-Janubiya", "Awlad Ali Belhani", "Krousiya Al-Gharbiya", "Krousiya Al-Markaziyya"],
    "Miskaen": ["At-Tawara Ash-Shamaliya", "At-Tawara Al-Janubiya", "Al-Jadidiyeen", "Al-Jabaliyin", "Al-Habib Thamer", "Al-Mardin", "Al-Mana'ama", "Al-Gharbiyeen", "Al-Kana'is", "Al-Qabliyeen", "An-Nour", "Al-Furadi", "Al-Barajin", "Beni Rabi'a", "Beni Klthoum", "An-Najajara", "Al-Masa'ideen"]
  };
  
  //monastir
  
  static const Map<String, List<String>> monastir = {
    "Al-Qal'a As-Sughra": ["Al-Qal'a As-Sughra Ash-Sharqiya", "Al-Qal'a As-Sughra Hachad", "Al-Qal'a As-Sughra Al-Madina", "An-Naqr", "Wadi Wilaya"],
    "Al-Munastir": ["Al-Madina", "Al-Madina 2", "Bab Al-Gharbi", "Ar-Rabit", "Al-Haliya", "Al-Haliya 2", "Saqqanis", "Khenis", "Khenis Ash-Shamaliya"],
    "Al-Wardanin": ["Al-Wardanin Ash-Shamaliya", "Al-Wardanin Al-Janubiya", "Manzel Khayr", "Sidi Bou Othman", "Wadi Al-Jabis"],
    "As-Sahalin": ["As-Sahalin Ash-Sharqiya", "As-Sahalin Al-Gharbiya", "Sidi Amer", "Mu'tamir", "Masjid Isa"],
    "Zarmadin": ["Az-Zawgha", "Manzel Al-Hayat", "Al-Milishat", "Zarmadin Ash-Shamaliya", "Zarmadin Al-Janubiya"],
    "Bani Hassan": ["Bani Hassan Al-Qabliya", "Bani Hassan Al-Jawfiya", "Hatem", "Al-Janahiya", "Al-Ghanada"],
    "Jamal": ["Jamal Al-Qabliya", "Jamal Al-Jawfiya", "Jamal Ash-Sharqiya", "Jamal Al-Gharbiya", "Zawiyat Qantash", "Bir At-Tayyeb", "Manzel Kamil", "Al-Hadadra", "At-Tayyara"],
    "Benguela": ["Benguela", "Benguela Al-Gharbiya", "Al-Manara", "Manzel An-Nour", "Al-Masdur", "Manzel Harb"],
    "Al-Maknin": ["Al-Maknin Ash-Sharqiya", "Al-Maknin Al-Qabliya", "Al-Maknin Al-Jawfiya", "Ras Al-Wadi", "Al-Maknin Al-Gharbiya", "Khayr Ad-Din", "Sidi Binur", "Manzel Farsi", "Ash-Sharaahil", "Amira Al-Fuhloul", "Amira Al-Hajjaj", "Amira At-Tawazra", "Amira At-Tawazra Al-Janubiya"],
    "Al-Baqalta": ["Al-Baqalta Ash-Shamaliya", "Al-Baqalta Al-Janubiya", "Al-Baqalta Ash-Sharqiya", "Al-Baghadi"],
    "At-Tablah": ["Homat As-Souq", "Al-Fadhlin", "Al-Ayasha", "As-Sukrin", "Boudris"],
    "Qasr Hilal": ["Ayad", "Sawa", "Buzwita", "Hayy Ar-Riyadh"],
    "Qusaiba Al-Midioni": ["Qusaiba Al-Midioni", "Tawza", "Banan Al-Qabliya", "Banan Al-Jawfiya", "Boudar"],
    "Sayada Lamta Bouhjar": ["Sayada Ash-Sharqiya", "Sayada Al-Gharbiya", "Lamta", "Bouhjar"]
  };
  
  //mahdiya
  
  static const Map<String, List<String>> mahdia = {
    "Mahdia": ["Mahdia", "Zuwila", "Zuwila Al-Janubiya", "Rjish", "Rjish Al-Janubiya", "Sheiba", "As-Saad", "Al-Jawada", "Az-Zahra", "Az-Zuqana", "Hayboun", "Ar-Raml", "Al-Hakayma Ash-Sharqiya", "Al-Hakayma Al-Gharbiya"],
    "Boumardas": ["Boumardas", "Al-Hous", "Karkar", "Az-Zarata", "Ar-Rawadi", "Ash-Shawariya", "Bohalal Al-Ali Al-Qabliya", "Bohalal Al-Ali Al-Jawfiya", "Manzil Hamza"],
    "Awlad Ash-Shamkh": ["Awlad Ash-Shamkh Al-Janubiya", "Awlad Ash-Shamkh Al-Shamaliya", "Awlad Omar", "Ash-Shuhaymat Al-Shamaliya", "Al-Ajilat", "As-Samra", "Bouslim", "Al-Maharza Al-Shamaliya"],
    "Shurbane": ["Shurbane", "Al-Mu'ati", "Ash-Shahda Al-Qabliya", "Ash-Shahda Ash-Sharqiya", "Al-Qawasem Al-Gharbiya", "Al-Qawasem Ash-Sharqiya", "Ash-Sharaf", "Al-Qardha Al-Gharbiya", "Al-Qardha Ash-Sharqiya", "Awlad Al-Hanashi"],
    "Habira": ["Habira", "Manzil Hachad", "Ar-Ruqayqa", "Ash-Shahda Al-Gharbiya", "Al-Maharza Al-Janubiya"],
    "As-Sawasi": ["As-Sawasi", "As-Sayida", "Sidi An-Nasir", "Sidi Zaid", "Bohalal", "Ash-Sharishira", "Al-Kassasiba", "Az-Za'irat", "Awlad Moulahim Al-Janubiya", "Awlad Moulahim Al-Gharbiya", "Ash-Shuhaymat Al-Qabliya"],
    "Al-Jam": ["Az-Zawiya", "Al-Murabitin", "Riyad Bohalal", "Al-Aitha", "Al-Mishalat", "Az-Zaghbana", "At-Tawahirya", "Al-Ababsa", "At-Tilalasa", "Al-Ashaba"],
    "Ash-Shaba": ["Ash-Shaba Al-Shamaliya", "Ash-Shaba Al-Janubiya", "As-Sa'afaat"],
    "Melloulch": ["Melloulch", "Al-Aitha", "Al-Mansura", "Bin Hussein", "Sidi Abdul Aziz"],
    "Sidi Alwan": ["Sidi Alwan Al-Gharbiya", "Sidi Alwan Ash-Sharqiya", "Zarda", "Saqiyat Al-Khadim", "Al-Basatin", "Wadi Bajja Al-Janubiya", "Wadi Bajja Al-Shamaliya", "Zalba Ash-Sharqiya", "Zalba Al-Gharbiya", "An-Nouza", "Wadi Qalat", "As-Saada"],
    "Qusur As-Saf": ["Al-Qasr", "Qusur As-Saf Al-Riyad", "Al-Qataneen", "Qusur As-Saf At-Taqaddum", "Salqta", "Al-Ghadabna", "Awlad Saleh", "Sidi Asakir Al-Gharbiya", "Ar-Rasharsha", "Al-Husaynat", "Al-Barada Al-Janubiya", "Al-Barada Al-Gharbiya"]
  };


}