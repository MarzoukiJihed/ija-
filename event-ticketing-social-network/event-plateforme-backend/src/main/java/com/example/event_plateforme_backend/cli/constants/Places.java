package com.example.event_plateforme_backend.cli.constants;

import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;

import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


public class Places {



    public static Map<String, Map<String, List<String>>> tunisia = new HashMap<>();

    static {
        Map<String, List<String>> sfax = new HashMap<>();

        sfax.put("Sfax", Arrays.asList("Al-Madina", "Bab Al-Bahr", "Al-Hay Al-Khairi", "Al-Basateen", "Al-Rabdh", "15 Novembre", "Ain Sheikh Rouh", "Al-Hay At-Taawidi", "Markaz Qaddour", "Markaz Al-Basha", "Sidi Abbas", "Muhammad Ali"));
        sfax.put("Sfax West", Arrays.asList("Markaz Shaker", "Hay Al-Habib", "Sakra", "Al-Alya", "Wadi Ar-Raml", "Al-Huda", "Hay Al-Bahri"));
        sfax.put("Saqiyat Az-Zeit", Arrays.asList("Saqiyat Az-Zeit", "Markaz Bou Asida", "As-Sadra", "Al-Anas", "Ash-Shihiya", "Taniur", "Sidi Saleh"));
        sfax.put("Saqiyat Ad-Dayer", Arrays.asList("Saqiyat Ad-Dayer", "Al-Khairiya", "Markaz As-Sabii", "Al-Badarna", "Sidi Mansour", "Hay Bourguiba", "As-Sultaniya", "Markaz Kanayesh"));
        sfax.put("Sfax South", Arrays.asList("Al-Ain", "Qarmada", "Buzian", "Al-Afaran Ash-Shamaliya", "Al-Khazanat", "Al-Awwabid", "Ayn Al-Mail"));
        sfax.put("Tina", Arrays.asList("Tina", "Sidi Abid", "Al-Hajeb"));
        sfax.put("Aqarib", Arrays.asList("Aqarib", "Qarqour", "Boulidiaab", "Al-Mahrouqa", "At-Turba", "Bin Sahloun", "Zalyana", "As-Sghar"));
        sfax.put("Jebniana", Arrays.asList("Jebniana", "Bataria", "Balch", "Hizq", "Al-Qallajeh", "Al-Ajnaka", "Al-Lawza", "Al-Hawd"));
        sfax.put("Al-Amira", Arrays.asList("Al-Amira", "Bliyana", "Al-Masatarya", "As-Salam", "Dhera Bin Ziyad", "Boudarbala"));
        sfax.put("Al-Hansha", Arrays.asList("Al-Hansha", "An-Nasr", "Sidi Hassan Belhaj", "Dukhan", "Bir Ash-Shuba", "Markaz Misbah", "Bir Saleh", "Al-Hijara", "Al-Jawada"));
        sfax.put("Manzil Shaker", Arrays.asList("Manzil Shaker", "Bou Jarbou", "Majel Ad-Daraj", "Bir Al-Malouli", "Bashka", "Bouthadi", "Al-Baq'a Al-Bayda", "Al-Awdanah", "Tilil Al-Ajla", "Al-Ashash", "Al-Haj Qasim", "Sha'lab"));
        sfax.put("Al-Ghurayba", Arrays.asList("Al-Ghurayba", "Al-Manar", "Al-Hashishina Ash-Shamaliya", "Al-Hashishina Al-Janubiya", "Ash-Shalal"));
        sfax.put("Bir Ali Ben Khalifa", Arrays.asList("As-Sidirat Ash-Shamaliya", "As-Sidirat Al-Janubiya", "Wadaran Ash-Shamaliya", "Wadaran Al-Janubiya", "Wadi Ash-Sheikh", "Al-Qandul", "Sidi Zaher", "Sidi Ali Bil'abed", "Al-Abaraj", "Bouslim", "Bir Ali Ben Khalifa", "An-Nador"));
        sfax.put("As-Sukhira", Arrays.asList("Sabiha", "Al-Khadra", "Nawal", "As-Sukhira", "Al-Qunaitira", "Sidi Muhammad", "Al-Hamada"));
        sfax.put("Al-Mahras", Arrays.asList("Al-Mahras", "Al-Mahras Al-Janubiya", "Ash-Shafar", "Sidi Ghrib", "Aitha Ash-Shalaya", "As-Samara"));
        sfax.put("Kerkennah", Arrays.asList("Al-Attaya", "Ar-Ramlah", "Sidi Faraj", "Mileta", "Al-Kalabin", "An-Najat", "Ash-Sharqi", "Al-Qantara", "Al-Qaratin", "Awlad Qasim"));

        tunisia.put("Sfax", sfax);
    }

    //beja
        static {
            Map<String, List<String>> beja = new HashMap<>();
            beja.put("Béja Nord", Arrays.asList("Béja", "Mzarâ", "Ksar Bardo", "Zouabi", "El Manar", "La Kasbah", "Azra", "Ghyria", "El Minshar", "Ksar Mezouar", "Bouhzem", "Nekkachia", "Gharaba", "Aïn Sultan"));
            beja.put("Béja Sud", Arrays.asList("Sidi Faraj", "El Houari", "Maqoula", "Hammam Sayala", "Sidi Ismaïl", "El Makhshabia", "Sidi Sehili", "Zouagha", "Mestouta"));
            beja.put("Amdoun", Arrays.asList("Zahra Médine", "Zahra Médine Sud", "Fraijia", "El Ghorfa", "Ramadhnia", "Maghraoua", "Sabah", "Majales", "El Hamra", "Ghezia", "Malek", "Tarrahouni", "El Qoussa", "El Jouza"));
            beja.put("Nefza", Arrays.asList("Nefza Est", "Nefza Ouest", "Ouachtata", "Kef Ennegro", "Zouaraâ", "Bouznah", "Maqtaa Hadid", "Ballif", "Jebel Eddis", "Fatnassa", "Ghiadha", "Zaga", "Tebaba", "Oued El Maâden", "Jmila", "Dhahirat"));
            beja.put("Teboursouk", Arrays.asList("Teboursouk Ville", "Aïn Karma", "Manshia", "Dougga", "Rihane", "Aïn Melliti", "Fedan Essouk", "Aïn El Hammam", "Aïn Jamela", "Bir Ettouta"));
            beja.put("Tibar", Arrays.asList("Tibar", "Djeba", "Aïn Eddfali", "Nechima"));
            beja.put("Testour", Arrays.asList("Testour", "Ibn Zaydoun", "Cité 26 Février", "Mazouga", "Zeldaou", "Ouled Salama", "Essloukiya", "Aïn Younes", "Sakhira", "Oued Ezzarga", "Sidi Abdelaziz", "Sidi Amer"));
            beja.put("Kebar", Arrays.asList("Kebar", "El Qamrati", "Qaram", "Dour Ismail", "Bir El Aach", "Khenigat Eddehan", "Kechab", "Cheikh El Wediane"));
            beja.put("Medjez El Bab", Arrays.asList("Medjez El Bab Ville", "Medjez El Bab Sud", "Sidi Médine", "El Ksar", "El Héri", "Touqaber", "Chouach", "Sidi Nasr", "Sidi Ahmed Jdidi", "Qrayât", "Haidous", "El Mwatiss", "Qraych El Oued", "Sidi Erraïs"));
            tunisia.put("Beja", beja);
        }
    //jendouba

        static {
            Map<String, List<String>> jendouba = new HashMap<>();
            jendouba.put("Jendouba", Arrays.asList("Zgadia", "Jendouba Sud", "En Nour", "Saâda", "El Malga", "Ettataouar", "Souq Essabt", "El Aitha", "Aïn Karima", "Maâla", "Jrif", "Azima"));
            jendouba.put("Jendouba Nord", Arrays.asList("El Ferdous", "El Hédi Ben Hussein", "Ezzouhour", "El Khadhra", "Es Souani", "Bulla Regia", "Zatfoura", "Chemtou", "Eddeir", "Souq El Jomaa"));
            jendouba.put("Bou Salem", Arrays.asList("Bou Salem Nord", "Bou Salem Sud", "Roumani", "Brahmi", "El Marja", "Bir El Akhdar", "El Kodia", "El Manqouch", "Sidi Obeid"));
            jendouba.put("Tabarka", Arrays.asList("Tabarka", "Errihane", "El Hamdiya", "El Hammam", "Aïn Essobh", "Enadhour", "Melloula", "Aïn El Mennoussi"));
            jendouba.put("Aïn Draham", Arrays.asList("Aïn Draham Ville", "Aïn Draham Al Ahwaz", "Ouled Sedra", "El Atatafa", "El Homrane", "Ettbaaniya", "El Khmairiya", "Seloul", "Errouighi", "Taqma", "Aïn Essalem", "Oued Ezzan"));
            jendouba.put("Fernana", Arrays.asList("Fernana", "Oued Ghrib", "Rabiaa", "Ouled Mofda", "El Qouaidia", "Beni M'tir", "Qouloub Etthiran", "Qouloub Etthiran Nord", "Hidhaïl", "El Aadhir", "El Jawawda", "Aïn El Biya", "Bou Hertema", "Halima", "Sidi Ammar"));
            jendouba.put("Ghardimaou", Arrays.asList("Ghardimaou", "Ghardimaou Nord", "El Maâden", "Errekha", "Aïn Sultan", "Ouachtata", "Edoura", "Essriya", "Fergoussan", "Faj Houssein", "El Marassen", "El Qalâa"));
            jendouba.put("Oued Meliz", Arrays.asList("Oued Meliz Est", "Oued Meliz Ouest", "Eddkhaylia", "Hkim Nord", "Hkim Sud"));
            jendouba.put("Balta Bouaouane", Arrays.asList("Asila", "Ghazala", "El Awadha", "El Baladia", "Ech Chouwala", "Beni Mohamed", "Es Semrane", "Balta", "Abdel Jabbar", "Bouaouane", "Oued Kassab", "Bou Laâba"));

            tunisia.put("Jendouba", jendouba);
        }
    //elkef

        static {
            Map<String, List<String>> kef = new HashMap<>();
            kef.put("Le Kef Ouest", Arrays.asList("Oued Erremel Nord", "Oued Erremel Sud", "El Houwarith Sud"));
            kef.put("Le Kef Est", Arrays.asList("Ech Charfiyeen", "Ben Ainin", "El Houwarith Nord", "Ez Zafran", "Oued Es Souani", "Oued Es Souani Sud", "Dyr El Kef", "Hached"));
            kef.put("Nebeur", Arrays.asList("Nebeur", "Sarkouna", "Tel El Ghazlan", "Sidi Khiar", "Mellag", "Bahra", "Sidi Meddine", "El Ksar", "Echettatla"));
            kef.put("Touiref", Arrays.asList("Touiref", "Melala", "Eddhiyab", "Oueljet Essedra"));
            kef.put("Sakiet Sidi Youssef", Arrays.asList("Sakiet Sidi Youssef", "Es Sfaia", "Aïn Mazer", "Jradou", "Ferchan", "Aïn El Karma", "Sidi Rabah", "Ettabia"));
            kef.put("Tajerouine", Arrays.asList("Tajerouine Nord", "Tajerouine Sud", "Aïn El Abaar", "Cité Bourguiba", "Sidi Mtir", "Ennajah", "Sidi Abdelbasset", "Jezza", "El Haoudh", "Menzel Salem", "Borj Eddiwane", "Qarn Halfaya"));
            kef.put("Kalaat Snan", Arrays.asList("Kalaat Snan", "Bou Jaber", "Es Safsaf", "Mezita", "El Falta", "Sedd El Khir", "Aïn Snan", "El Hmima", "El Mahjouba"));
            kef.put("Kalaat Khasba", Arrays.asList("Kalaat Khasba", "Hentaia", "Sidi Ahmed Salah", "Enadhour"));
            kef.put("Jrissa", Arrays.asList("Jrissa Centre", "Jrissa Nord", "Jrissa Sud", "Besriyana", "Fajj Ettamer", "Ennaayem"));
            kef.put("Kasra", Arrays.asList("Kasra", "Aïn El Qosayba", "Bano", "El Lawata", "Aïn Fadhil", "Ezzitouna"));
            kef.put("Dahmani", Arrays.asList("Dahmani", "Dahmani Nord", "Ez Zouarine", "Tharmada", "Obeida", "Aba", "El Medina", "Sidi Berkat Nord", "Sidi Berkat Sud"));
            kef.put("Sers", Arrays.asList("Sers Nord", "Sers Sud", "Cité Ennour", "Bou Slaia", "El Arbess", "El Marja", "El Abaar", "El Abaar Est", "El Aas"));

            tunisia.put("Kef", kef);
        }
    //seliana

        static {
            Map<String, List<String>> siliana = new HashMap<>();
            siliana.put("Siliana Nord", Arrays.asList("Siliana Ville", "Siliana Nord", "El Arab", "Jama", "Mssouj", "El Joui", "El Khlassa", "Aïn Edissa"));
            siliana.put("Siliana Sud", Arrays.asList("Siliana Sud", "Marj El Mokaddem", "Es Safina", "Sidi Morshed", "Sidi Mansour", "Sidi Hamada", "Sejja", "Oulad Zannak", "El Qabel"));
            siliana.put("Bouarada", Arrays.asList("Ahwaz Bouarada", "Bouarada", "Ftis", "Hanshir Errouman", "Sidi Abdennour", "Tarf Echemmâ"));
            siliana.put("Gaâfour", Arrays.asList("Gaâfour Est", "Gaâfour Ouest", "El Akhawet", "Aïn Zrig", "Ahwaz Nord", "Ahwaz Sud", "El Aqssab"));
            siliana.put("El Aroussa", Arrays.asList("El Aroussa", "Boujlida", "Ermil", "Msarata", "Sidi Ayed"));
            siliana.put("Le Krib", Arrays.asList("Le Krib Nord", "Le Krib Sud", "Eddekhania", "Hammam Biyada Nord", "Hammam Biyada Sud", "Borj El Massoudi Nord", "Borj El Massoudi Sud"));
            siliana.put("Bourouis", Arrays.asList("Bourouis Nord", "Bourouis Sud", "Ettreisha", "El Abbassi", "Aïn Achour", "Station Le Krib"));
            siliana.put("Makthar", Arrays.asList("Makthar Nord", "Makthar Sud", "Sayar", "El Qarâa", "Bazz", "Beni Hazem", "Ras El Ouali", "Es Seddine", "Ech Chouarnia", "Sand El Haddad", "Es Soualem"));
            siliana.put("Rouhia", Arrays.asList("El Hbabsa Nord", "El Hbabsa Sud", "El Jmilet", "Es Smirat Nord", "Es Smirat Sud", "El Mssahla", "El Haria", "Rouhia", "El Hmima", "Bouajila"));
            siliana.put("Kesra", Arrays.asList("Kesra", "El Hammam", "El Mansoura Nord", "El Mansoura Sud", "Bou Abdallah", "El Karia Nord", "El Karia Sud", "El Fodoul", "El Louza"));
            siliana.put("Bargou", Arrays.asList("Bargou", "Ahwaz Bargou", "Oulad Faraj", "Sidi Saïd", "Aïn Ferna", "Aïn Bousaadia", "Ed Derija", "El Bahrine"));

            tunisia.put("Siliana", siliana);
        }
    //Kairouan

        static {
            Map<String, List<String>> kairouan = new HashMap<>();
            kairouan.put("Kairouan Nord", Arrays.asList("El Ansar", "El Jamaa Nord", "El Jamaa Sud", "El Qiblia Nord", "El Jeblia Nord", "El Jeblia Sud", "El Manshiya", "El Aghaliba", "El Batten", "Dhraâ Ettammar", "El Matbesseta", "El Ghabet"));
            kairouan.put("Kairouan Sud", Arrays.asList("El Mansoura Nord", "El Mansoura Sud", "El Qiblia Sud", "Merg El Lil", "Rekkada", "Zroudh", "Ettebban", "Oulad Nahar", "El Khazazia", "El Mekhsouma", "Ennebch", "Zaafrana", "El Khadhra", "El Hammam", "Briket El Argoub"));
            kairouan.put("Ech Chbika", Arrays.asList("Ech Chbika", "El Jawawda", "El Awamria", "Er Rouissate", "Abida", "Sidi Ali Ben Salem", "Hemad", "El Karma"));
            kairouan.put("Es Sbikha", Arrays.asList("Es Sbikha Centre", "Aïn Boumra", "El Friouat", "Sidi Messaoud", "Ed Dkhila", "Eddhriâat", "El Qfai", "El Alem", "El Qatifa", "El Oueitha", "Sisseb", "Ech Chorfaa", "Ech Chaqqafia", "Serdiana", "Oued El Kheriouâ"));
            kairouan.put("Oueslatia", Arrays.asList("Maârouf", "Oueslatia Est", "Oueslatia Ouest", "El Manzil", "Jebel Serj", "Zaghdaoud", "Jebel Errihane", "Oued El Qsab", "El Bahaïer"));
            kairouan.put("Haffouz", Arrays.asList("Haffouz Centre", "Khit El Oued", "Oued El Jebbes", "Aïn El Beydha", "El Hofia", "Ech Chrichira", "Tarza Sud", "Oulad Khalfallah"));
            kairouan.put("El Alâa", Arrays.asList("El Alâa", "El Messaïd", "El Qotter", "Masyouta El Hanachir", "Masyouta Ennegaz", "Sayada Nord", "Sayada Sud", "Oulad Omar", "Tarza Nord"));
            kairouan.put("Hajeb El Ayoun", Arrays.asList("Hajeb Centre", "Ahwaz Hajeb", "Ech Chouachi", "Es Sarja", "El Qantara", "El Hedaya", "El Ghouiba", "Oued El Hajal", "Er Rahima"));
            kairouan.put("Nasrallah", Arrays.asList("Nasrallah Centre", "Ahwaz Nasrallah", "El Menara", "El Kebara", "El Brikat"));
            kairouan.put("Ech Cherarda", Arrays.asList("Ech Cherarda", "Bir El Helou", "Oulad Farjallah Sud", "Ech Chraïtia Sud", "El Qosour"));
            kairouan.put("Bouhajla", Arrays.asList("Bouhajla Centre", "Ahwaz Bouhajla", "Jouhina Sud", "Jouhina Nord", "El Qotitir", "Oulad Achour", "El Fath", "Oulad Farjallah Nord", "Ennasr", "Bir Mssikine", "El Mouissat", "Bir Boussari", "Ech Chraïtia Nord", "Ech Chouamekh"));
            kairouan.put("Aïn Jloula", Arrays.asList("Jebel Oueslat", "Aïn Jloula"));
            kairouan.put("Menzel Mehiri", Arrays.asList("El Hmayedat", "El Fejij", "Ettouila"));

            tunisia.put("Kairouan", kairouan);
        }
    //sidibouzid

        static {
            Map<String, List<String>> sidiBouzid = new HashMap<>();
            sidiBouzid.put("Sidi Bouzid Ouest", Arrays.asList("Sidi Bouzid", "Sidi Bouzid Sud", "En Nour", "Sidi Bouzid Ouest", "Sidi Salem", "El Hechria", "El Friou", "Es Seddaqia", "Oum El Adham 1", "Oum El Adham 2", "Ettouila", "En Nasr"));
            sidiBouzid.put("Sidi Bouzid Est", Arrays.asList("Ahwaz", "Benour", "Faïdh", "Es Souda", "El Amra", "El Mkarim", "El Mkarim Est", "El Aqqla", "Aïn Rbaw", "El Hania Abazid", "Qarat Hadid", "Ez Zitouna"));
            sidiBouzid.put("Jelma", Arrays.asList("Jelma Est", "Jelma Ouest", "Ez Zirig", "Selta", "Zaghmar", "Ghdhir Ez Zitoun", "Batn El Ghazal Sud", "Batn El Ghazal Nord", "El Adhla", "El Hmima", "El Abyadh"));
            sidiBouzid.put("Sbiba Oulad Asker", Arrays.asList("Es Sebala", "El Amra", "Es Sadd", "Mghila", "El Ouyoun"));
            sidiBouzid.put("Bir El Hafey", Arrays.asList("Bir El Hafey", "El Mouhammedia", "El Qasr", "Bir Amama", "El Mzara", "Es Salama", "Wargha", "Rahhal", "Bir Bousbia"));
            sidiBouzid.put("Sidi Ali Ben Aoun", Arrays.asList("Sidi Ali Ben Aoun", "Er Rabta", "Es Sahla", "El Waara", "Ibrahim", "El Mansoura Est", "Oulad El Mansoura Ouest"));
            sidiBouzid.put("Menzel Bouzaiane", Arrays.asList("Menzel Bouzaiane", "En Nawamer", "Qallal", "El Khrchef", "El Khrouba", "El Omria", "El Omran"));
            sidiBouzid.put("Meknassy", Arrays.asList("El Jbass", "El Ghris Ouest", "Mche", "Meknassy Est", "Meknassy Ouest", "Meknassy Nord", "Ez Zawara", "El Mabrouka", "En Nasr"));
            sidiBouzid.put("Souk Jedid", Arrays.asList("Souk Jedid", "Ghriaouès", "El Qsaira", "Seguedal", "Er Rmilia", "Oulad El Faleh", "Ez Zafzaf", "Bir Badr"));
            sidiBouzid.put("Mazzouna", Arrays.asList("Mazzouna", "El Founi", "Bouhedma", "El Ghris Est", "El Khobna", "Ed Douara", "El Khwi", "El Besbas", "Es Sadd"));
            sidiBouzid.put("Regueb", Arrays.asList("Regueb", "Qasr El Hammam Est", "Goulab", "Er Redaa", "Er Redaa Est", "Bou Dinar", "Qasr El Hammam Ouest", "Qabrar", "Rayhana", "Es Sekba", "Ferch Ghrib", "Oulad Aouni"));
            sidiBouzid.put("Essaïda", Arrays.asList("Essaïda Nord", "Essaïda Sud", "Essaïda Est", "El Khchem Est", "El Khchem Ouest"));
            sidiBouzid.put("Oulad Haffouz", Arrays.asList("Oulad Haffouz", "Edh Dhouibate Sud", "Sidi Khleif", "El Hania", "Kassouda", "El Mbarekia", "Ech Chouachnia", "Sidi El Lafi", "Edh Dhouibate Nord"));

            tunisia.put("Sidi Bouzid", sidiBouzid);
        }
    //Kasserine

        static {
            Map<String, List<String>> kasserine = new HashMap<>();
            kasserine.put("Kasserine Nord", Arrays.asList("En Nour Est", "En Nour Ouest", "El Bassatine", "El Khadhra", "El Aarich", "Bou Laâba"));
            kasserine.put("Kasserine Sud", Arrays.asList("El Oueija", "Bou Lehijate", "Maqdoudach", "Bou Zguem", "Sidi Hrath", "Ed Deghra"));
            kasserine.put("Ezzouhour", Arrays.asList("Ezzouhour Est 1", "Ezzouhour Est 2", "Ezzouhour Ouest 1", "Ezzouhour Ouest 2", "Ezzouhour Ouest 3", "Ezzouhour Ouest 4"));
            kasserine.put("Hassi El Ferid", Arrays.asList("Hassi El Ferid", "El Hchaïm", "Khenqat Ej Jazya", "Es Sloum", "El Kamour"));
            kasserine.put("Sbeitla", Arrays.asList("Sbeitla", "Hay Essourour", "Semmama", "Er Rkhmat", "El Qana", "Ed Douleb", "Ech Charaiâ", "Mechreq Esh Shams", "El Ouesâia", "El Khadhra", "El Athar", "Ez Mezraâ", "El Qarâa El Hamra", "El Qasr"));
            kasserine.put("Sbiba", Arrays.asList("Sbiba", "Ahwaz", "Oued El Hatab", "Ibrahim Ezzahar", "Ain Ziyan", "Et Themadh", "Ain El Khmaysia"));
            kasserine.put("Jedeliane", Arrays.asList("Jedeliane", "Faj Tarebh", "Ain El Hmadenia", "Mahrza", "Ain Oum Ej Jdour"));
            kasserine.put("El Ayoun", Arrays.asList("El Ayoun", "El Qarine", "El Berek", "El Bouajer", "Touche", "Ain Esselsla"));
            kasserine.put("Thala", Arrays.asList("Thala Est", "Thala Ouest", "Ed Dechra", "Ain El Jadida", "Bermagna", "Oued Errach", "Ej Joue", "El Hmad", "Zalfan", "Bou El Ahnesh", "Sidi Mohamed", "Oueljet Eddhel", "Ech Chafii"));
            kasserine.put("Haïdra", Arrays.asList("Haïdra", "Ettabbaqa", "El Mekimen", "El Ajrad", "Es Seri", "Ain Ed Defla"));
            kasserine.put("Foussana", Arrays.asList("Foussana", "Foussana Ahwaz", "Khammouda Nord", "Khammouda Sud", "Oulad Mahfoudh", "Afrane", "El Meziraâ", "El Adhira", "El Hazza", "El Brika", "Bou Driaas", "Ain Ej Jnen", "Er Rtybat"));
            kasserine.put("Feriana", Arrays.asList("Feriana", "El Arq", "El Ahwach", "Es Sakhirat", "El Arar", "Hanachi", "Qaret Ennaam", "Bou Shebka", "Oum Ali", "Bouhia", "Tlebet", "Abdeladhim"));
            kasserine.put("Majel Belabbes", Arrays.asList("Majel Belabbes Nord", "Majel Belabbes Sud", "Oum El Aqsab", "En Nadhour", "Hnchir Oum El Khir", "Soula", "Qrouâ Ej Jdira"));

            tunisia.put("Kasserine", kasserine);
        }
    //gabes

        static {
            Map<String, List<String>> gabes = new HashMap<>();
            gabes.put("Gabès Ville", Arrays.asList("La Zone 1", "La Zone 2", "La Zone 3", "La Zone 4", "Chett Sidi Abd Essalam"));
            gabes.put("Gabès Ouest", Arrays.asList("Er Remathi", "Bouchma", "En Nahal", "El Jaoula", "Chennani Nord", "Chennani Est", "Chennani Ouest"));
            gabes.put("Gabès Sud", Arrays.asList("Tablabo", "Sidi Abi Labbaba", "Zrig Edkhilania", "La Zone 5", "Meddou", "Limawa", "El Amazir"));
            gabes.put("Ghannouch", Arrays.asList("Ghannouch Est", "Ghannouch Ouest", "Ghannouch Sud", "Ghannouch Nord"));
            gabes.put("Matmata 1", Arrays.asList("Matmata Nord", "Matmata Sud", "Wadherf Nord", "Wadherf Sud", "El Akariat", "El Hicha", "El Meida"));
            gabes.put("Monastir El Habib", Arrays.asList("Oued El Zaytoun", "El Fajij", "El Mahmala", "Es Saki", "Rabiâ Wael", "Zqratta", "Monastir El Habib"));
            gabes.put("Hamma", Arrays.asList("La Zone Nord", "El Qasr", "La Zone Est 1", "La Zone Est 2", "La Zone Qibli", "Farhat Hached", "Chanchou", "El Bahayr", "Bashima El Bourj", "Bashima El Qalb", "Bouatchoush", "Habib Thamer", "La Zone Ouest"));
            gabes.put("Matmata 2", Arrays.asList("Matmata", "Tchin", "Temzert"));
            gabes.put("Matmata Nouvelle", Arrays.asList("Matmata Nouvelle", "Haddaj", "Ez Zarwa", "Beni Issa", "Beni Zeltoun"));
            gabes.put("Mareth", Arrays.asList("Mareth", "Mareth Nord", "Sidi Etouati", "Ez Zarkine", "Ayoune Ez Zarkine", "Warefin", "Ez Zarat", "El Allaya", "Aram", "Ktana", "Zrig El Ghendri"));
            gabes.put("Dkhila Toujan", Arrays.asList("Toujan", "Zemrten", "Ain Tonin", "Dkhila Toujan"));

            tunisia.put("Gabes", gabes);
        }
    //mednine

        static {
            Map<String, List<String>> mednine = new HashMap<>();
            mednine.put("Medenine Nord", Arrays.asList("Beni Ghazil", "2 Mai", "Medenine Ouest", "20 Mars", "Medenine Nord", "Oum Ettamer Ouest", "Oum Ettamer Est", "Koutine"));
            mednine.put("Medenine Sud", Arrays.asList("Medenine Sud", "Medenine Est", "El Laba", "Hassi Omar", "Wadi Es Seder", "Hassi Medenine", "Derghoulia", "Es Sweitir", "Omra El Jdida", "Bougarra"));
            mednine.put("Beni Khadash", Arrays.asList("Beni Khadash", "Rahala", "El Dekhila", "Warjegin", "Wadi El Khail", "Zaghaya", "El Bniya", "El Fajij", "El Manzala", "Zemour", "El Hamimiya", "El Bahira", "El Qasr El Jdida"));
            mednine.put("Ben Guerdane", Arrays.asList("Ben Guerdane Nord", "Ben Guerdane Sud", "As Siyaha", "Jamila", "El Moammarat", "El Aamaria", "Et Tabbai", "El Warassnia", "Jalal", "El Nefatia", "Es Shehbaniya", "Sharab Er Rjal"));
            mednine.put("Jerjis", Arrays.asList("Jerjis", "2 Mars", "Et-Taher Sfar", "El Jdariya", "El Bsatine", "Es Souihil", "Wadi Et-Tiyab", "Hassi El Jarbi", "Khoui El Ghadir", "Hammadi", "Hicham El Hammadi", "El Gherabat", "El Krouibis", "Hammadi Boutefaha", "El Aqla", "Shamakh"));
            mednine.put("Djerba Houmet Essouk", Arrays.asList("Tawrit", "Boumellal", "El Jawami", "Fato", "Mazraia", "Sedghian", "El Walagh", "Es Sawani", "Er Riyad", "El Hashan", "Mellita"));
            mednine.put("Djerba Midoun", Arrays.asList("Midoun", "Arko", "El Mahboubin", "Beni Maqil", "Sedouikch", "El Mai", "Ribana"));
            mednine.put("Djerba Ajim", Arrays.asList("Ajim", "El Khannasa", "Mazran", "Gellala", "Wadi Ez Zbib", "El Qara"));
            mednine.put("Sidi Makhlouf", Arrays.asList("Sidi Makhlouf", "El Kharin", "El Maghrawia", "El Jarf", "El Bdawi", "Omra", "El Raqouba Est", "El Drajawa", "El Raqouba Ouest", "El Ghbay", "El Qasba"));

            tunisia.put("Mednine", mednine);
        }
    //gafssa

        static {
            Map<String, List<String>> gafsa = new HashMap<>();
            gafsa.put("Gafsa Nord", Arrays.asList("Qatis", "Er Rahiba", "Er Rahiba Sud", "Qusur El Ikhwa", "El Mtkidas", "El Faj", "Manzel Mimoun"));
            gafsa.put("Sidi Ayash", Arrays.asList("Sidi Ayash", "Sidi Ayash Est", "El Amaymya", "Manzel El Qamoudi", "El Qarya", "Es Souinitra"));
            gafsa.put("El Qasr", Arrays.asList("El Qasr", "El Qasr Est", "Lala", "Hay Hached", "Omra", "El Matar"));
            gafsa.put("Gafsa Sud", Arrays.asList("Gafsa Ville", "Gafsa Est", "Hay Es Sourour", "El Assala", "Sidi Ahmed Zarrouk", "Wadi Eillu", "El Moulai", "Hay En Nour", "Hay El Shabab", "El Aqila", "Kaf Derbi", "El Nador"));
            gafsa.put("Om El Arayess", Arrays.asList("Om El Arayess Centre", "Om El Arayess El Mahatta", "El Shnoufiya", "Es Sweitir", "Ed Douara"));
            gafsa.put("Sidi Boubaker", Arrays.asList("Sidi Boubaker", "Om El Aqssab"));
            gafsa.put("Redayf", Arrays.asList("Redayf Centre", "Redayf Nord", "Redayf Sud", "Redayf El Mahatta", "Tabdit"));
            gafsa.put("Metlaoui", Arrays.asList("Metlaoui Centre", "Metlaoui El Mahatta", "Es Sqi El Qibli", "Hay El Amal El Gharbi", "Hay El Amal El Sharqi", "Mazira", "Wadi El Arta", "El Maqroun", "El Thalja", "Risha En Naam"));
            gafsa.put("El Muzila", Arrays.asList("El Muzila Centre", "El Hay El Aamali", "Sohaib", "Es Sqi"));
            gafsa.put("El Gattar", Arrays.asList("El Gattar El Gharbi", "Erts", "El Gattar El Sharqi", "El Anq", "Es Sakat", "Bir Saad"));
            gafsa.put("Belkhir", Arrays.asList("El Aayasha", "Belkhir", "Et Talh El Sharqi", "Et Talh El Gharbi", "Jbila El Wasat", "Oulad El Hajj"));
            gafsa.put("Es Sended", Arrays.asList("Es Sended Nord", "Es Sended Sud", "Majora", "Aleim"));
            gafsa.put("Sanos", Arrays.asList("Sanos", "El Jdida", "Abd Es Sadiq"));

            tunisia.put("Gafsa", gafsa);
        }
    //tozeur

        static {
            Map<String, List<String>> tozeur = new HashMap<>();
            tozeur.put("Tozeur", Arrays.asList("Msaghouna", "Az Zubda", "Al Hibaila", "Al Hwadif", "Al Qitna", "Ras Edh Dharaa Hala", "Al Izdihar", "Hay El Matar", "Ash Shabia", "Al Hadr"));
            tozeur.put("Dekah", Arrays.asList("Dekah Nord", "Dekah Sud", "Sab' Abbar", "Al Mahasen", "Bouhhelal", "Daghoms"));
            tozeur.put("Tameghza", Arrays.asList("Tameghza", "Chibika", "Midas", "Ayn El Karma", "Fum El Khnika", "Ramitha"));
            tozeur.put("Nefta", Arrays.asList("Ach-Chafi'i Ash-Sharif", "Ghrat Juwan", "Al Waha", "As Sanni", "Al Ayoun", "At-Tahrir", "Al Asil", "Al Khadr Ben Hussein"));
            tozeur.put("Hazoua", Arrays.asList("Hazoua", "Hatam", "Ayn Oulad El Ghrissi"));
            tozeur.put("Hamma El Jerid", Arrays.asList("Al Hamma", "Shakmo", "An-Namlats"));

            tunisia.put("Tozeur", tozeur);
        }
    //tatouine

        static {
            Map<String, List<String>> tatouine = new HashMap<>();
            tatouine.put("Tataouine Nord", Arrays.asList("An-Nazha", "At-Tadamun", "An-Nasr", "Wadi Al-Qamh", "Bouroumet", "Tallet", "Wadi Al-Ghar", "Al-Maouna", "Az-Zahra", "Qatoufa", "Khatima", "As-Saada", "Al-Qala'a Ash-Sharqiya", "Al-Qala'a Al-Gharbiya", "Bani Bilal"));
            tatouine.put("Tataouine Sud", Arrays.asList("Tataouine Al-Madina", "Tataouine Al-Olya", "Al-Mzoturiya Ash-Shamaliya", "Al-Mzoturiya Al-Janoubiya", "Gargar", "Hay Al-Barr", "Qasr Al-Muqabala", "Chnini Al-Jadida", "Chnini", "Ad-Douirat", "Al-Masrab", "Ar-Raqba", "Ras Al-Wadi", "Bir Al-Thalathin", "Bani Baraka-Tunekt"));
            tatouine.put("As-Semmar", Arrays.asList("Kershaw", "As-Semmar", "Al-Ghriyani"));
            tatouine.put("Al-Bir Al-Ahmar", Arrays.asList("Al-Bir Al-Ahmar Ash-Sharqiya", "Al-Bir Al-Ahmar Al-Gharbiya", "As-Sand", "Al-Arqoub", "Qaraqir", "Al-Madina", "Al-Basatin"));
            tatouine.put("Ghamrassen", Arrays.asList("Ghamrassen", "Al-Waha", "Az-Zuhur", "Al-Qardab", "Al-Farsh", "Qarmasa", "Qasr Al-Haddada", "Al-Madina Al-Jadida", "Qasr Al-Murabitin", "Wadi Al-Khayl"));
            tatouine.put("Dhiba", Arrays.asList("Dhiba Ash-Sharqiya", "Dhiba Al-Gharbiya"));
            tatouine.put("Ramada", Arrays.asList("Ramada Ash-Sharqiya", "Ramada Al-Gharbiya", "Nakrief", "Kanbout", "Bir Amr", "Burj Al-Khadra", "Maghna"));
            tatouine.put("Bani Mahira", Arrays.asList("Qasr Mahira", "Bani Mahira Ash-Sharqiya", "Qasr Aoun", "Al-Marra", "Ar-Rahash"));

            tunisia.put("Tatouine", tatouine);
        }
    //gbeli

        static {
            Map<String, List<String>> gbeli = new HashMap<>();
            gbeli.put("Qibli Al-Janoubi", Arrays.asList("Qibli Al-Janoubi", "Bazma", "Jemna Ash-Shamaliya", "Jemna Al-Janoubiya", "Bashla", "Jarsin", "Al-Bilaydat", "Bani Muhammad", "Janoura"));
            gbeli.put("Qibli Ash-Shamali", Arrays.asList("Qibli Ash-Shamaliya", "Qibli Ash-Sharqiya", "Al-Mansoura", "Ar-Rabita", "Tanbar", "Limaks-Estiftemiya", "Talmin", "Tanbib", "Saydan", "Al-Qattaya"));
            gbeli.put("Souq Al-Ahad", Arrays.asList("Al-Manshiya", "Bou Abdullah", "Umm As-Sama'a", "Az-Zawiya", "Bashri", "Fatnasa", "Naqa"));
            gbeli.put("Douz Ash-Shamali", Arrays.asList("Douz Ash-Sharqiya", "Al-Abadala", "Al-Qalaa", "Al-Awina Ash-Shamaliya", "Al-Awina Al-Janoubiya"));
            gbeli.put("Douz Al-Janoubi", Arrays.asList("Douz Al-Gharbiya", "Al-Adhara", "Ghalisiya", "Nawil Ash-Shamaliya", "Nawil Al-Janoubiya"));
            gbeli.put("Al-Fawar", Arrays.asList("As-Sabriya Al-Gharbiya", "As-Sabriya Ash-Sharqiya", "Gharib", "Bashni Ad-Darajine", "Ghaydima"));
            gbeli.put("Rajim Matouk", Arrays.asList("Rajim Matouk", "Al-Matrooha"));

            tunisia.put("Gbeli", gbeli);
        }
    //tunis

        static {
            Map<String, List<String>> tunis = new HashMap<>();

            tunis.put("Carthage", Arrays.asList("Sidi Bou Said", "Amilcar", "Carthage Byrsa", "Carthage Beach", "Yasmina", "Mohamed Ali"));
            tunis.put("Medina", Arrays.asList("Medina", "Hafsia", "Bab El-Benat", "Souq En-Nahhas", "Souq Al-Aswaq", "Bab El-Manara", "Turbat El-Bay", "Az-Zarari'a", "Sidi Ali Azouz", "At-Tawfiq", "As-Sabbaghine", "Sidi Bou Mendil"));
            tunis.put("Bab Bhar", Arrays.asList("Bab El-Bahr", "El-Hadaiq", "Lac de Tunis", "Monji Slim", "Habib Thamer", "Tayeb El-Meheri", "Hadi Chaker", "Sidi El-Bahri"));
            tunis.put("Bab Souika", Arrays.asList("Trinja", "Bab El-Khadra", "Bab Saadoun", "Bourj Zouara", "Bab El-Asal", "El-Halfawin", "Bab Souika", "Bab Sidi Abdel Salam", "Az-Zawiya Al-Bakriya", "Hammam Erremmi", "Sidi El-Jabali"));
            tunis.put("El Omrane", Arrays.asList("El Omrane", "El Jebel El-Ahmar", "Hayy Az-Ziatin", "Ras At-Tabya", "Bir Atiq", "Wadi Es-Sebai"));
            tunis.put("El Omrane Al-Alaa", Arrays.asList("Hayy Ben Khaldoun 1", "Ramana", "Hayy Ben Khaldoun 2", "Hayy Ben Khaldoun 6", "Hayy Al-Intilaka", "El Omrane Al-Alaa", "An-Nassim", "Ahmed Talili", "As-Sidiq"));
            tunis.put("At-Tahrir", Arrays.asList("At-Tahrir 1", "At-Tahrir 2", "At-Tahrir 3", "At-Tahrir Al-A'la", "El-Hadiqa"));
            tunis.put("El Manzeh", Arrays.asList("Ghura Juwan", "El Manzeh", "El-Fath", "El-Manar", "El-Manar(1)"));
            tunis.put("Hayy El Khadra", Arrays.asList("Hayy El Khadra", "Khair Eddine Pacha", "Hayy El-Hadaiq", "Hayy As-Salam", "Ali Belhawan", "Farhat Hachad", "Ash-Sharqiya", "El-Buhaira"));
            tunis.put("Bardo", Arrays.asList("Bardo", "Bardo Ash-Shamali", "Bardo Al-Janoubi", "El-Hadiqa", "Boushoucha", "Al-Iqama At-Tayiba", "Khezndar", "Al-Fath", "Qasr As-Sa'id", "Qasr As-Sa'id 2", "Al-Bassatin", "As-Sa'ada", "Qasr Al-Bartal", "Ibn Sina"));
            tunis.put("Sijoumi", Arrays.asList("Hayy Hilal", "Ali Belhawan", "An-Najah", "Hayy Ash-Shuhada", "Bir A'niyba", "Al-Mala'sin"));
            tunis.put("Az-Zuhur", Arrays.asList("Az-Zuhur", "Az-Zuhur 4", "As-Sa'ada", "As-Samaran", "Hayy At-Tayaran", "Bash Hanaba"));
            tunis.put("El Harariyah", Arrays.asList("El Harariyah", "Az-Zuhur 5", "Al-Aqba", "Al-Aqba Al-A'la", "Ghadir Al-Qilla", "Al-Anatith", "Al-Fala", "Tariq Bin Ziyad", "Az-Zahruni"));
            tunis.put("Sidi Hussein", Arrays.asList("Bourj Shakir", "Al-Jiara", "Sidi Hussein", "25 Jouiliya", "14 Janvier", "20 Mars", "Attar", "Birin", "Mughira Inzal"));
            tunis.put("El Wardiya", Arrays.asList("El Wardiya", "Bouqutfa", "At-Taher Safar", "Hayy Al-Izdihar", "Hayy Mohamed Ali", "Sidi Belhassen"));
            tunis.put("Al-Kabariyya", Arrays.asList("Al-Kabariyya(1)", "Al-Kabariyya(2)", "Al-Kabariyya(3)", "Al-Kabariyya(4)", "Hayy An-Nour", "Ibn Sina(1)", "Ibn Sina(2)", "Al-Murouj(2)"));
            tunis.put("Sidi El-Bachir", Arrays.asList("Sidi El-Bachir", "Sidi Mansour", "Miq'al Az-Zayem", "Farhat Hachad", "Abu El-Qasim Ash-Shabi", "As-Sayyida El-Munobia"));
            tunis.put("Jebel Jloud", Arrays.asList("Sidi Fathallah", "Ali Bash Hanba", "Al-Qarjouma", "Hayy Al-Fath", "As-Sabkha", "Al-Afran", "Jebel Jloud"));
            tunis.put("Halq El Wadi", Arrays.asList("Halq El Wadi", "Halq El Wadi Casino", "Khair Eddine", "Tayeb El-Meheri", "Hayy As-Salama"));
            tunis.put("El Kram", Arrays.asList("El Kram Ash-Sharqi", "Ar-Riyadh", "Al-Buhaira", "Sidi Faraj", "El Kram Al-Gharbi", "Sidi Omar", "Al-Bir Al-Hlou"));
            tunis.put("El Marsa", Arrays.asList("El Marsa Ash-Shati", "El Marsa Al-Madina", "El Marsa El-Hadaiq", "El Marsa Ar-Riyadh", "Ar-Ramila", "El Marsa Al-Muntazah", "Gammarth", "Gammarth Al-‘Ulya", "Sidi Daoud", "Al-Bahr Al-Azraq"));

            tunisia.put("Tunis", tunis);

        }  //ariana

        static {
            Map<String, List<String>> ariana = new HashMap<>();
            ariana.put("Ariana City", Arrays.asList("Ariana Al-Jadida", "Ariana Al-'Ulya", "Ariana Al-Madina", "Al-Manzeh 5", "Al-Manzeh 6", "At-Ta'mir", "Yasmina", "An-Nasr 1", "An-Nasr 2"));
            ariana.put("Sokra", Arrays.asList("Sokra", "Dar Fadal", "Al-Bassatin", "Chatrana", "Bourj Al-Wazir", "An-Nassim", "At-Ta'mir 5"));
            ariana.put("Raoued", Arrays.asList("Jaafar", "An-Nakhilat", "Al-Madina Al-Fadhila", "Al-Ghazala", "Raoued", "Bourj At-Tawil", "Sidi Omar Bou Khatywa"));
            ariana.put("Kalaat El-Andalous", Arrays.asList("Kalaat El-Andalous", "Kalaat El-Andalous Al-Gharbi", "Qantara Benzert", "Bouhnesh", "Al-Hisyan", "An-Nahli"));
            ariana.put("Sidi Thabet", Arrays.asList("Sidi Thabet", "Bajawa", "Monji Slim", "Sebala Ben Ammar", "Sharafesh"));
            ariana.put("Hayy Ettadhamen", Arrays.asList("Hayy Ettadhamen", "Ibn Khaldoun", "9 Avril", "18 Janvier", "2 Mars", "Monji Slim", "At-Tadhamen 4", "Abu Al-Qasim Ash-Shabi", "Khair Eddine Pacha"));
            ariana.put("El Mnihila", Arrays.asList("El Mnihila", "Ar-Rafaha", "An-Nasr", "Al-Bassatin", "15 Octobre"));

            tunisia.put("Ariana", ariana);
        }
    //mannouba

        static {
            Map<String, List<String>> manouba = new HashMap<>();
            manouba.put("Manouba", Arrays.asList("Manouba", "Manouba Al-Wusta", "Sidi Omar", "Denden", "Qasr As-Said", "Denden Al-Janubi"));
            manouba.put("Wadi El-Lail", Arrays.asList("Wadi El-Lail", "As-Saida", "Ar-Riyadh", "Hayy Al-Ward", "An-Najat", "Sanhaja", "Al-Qabba'a"));
            manouba.put("Tebourba", Arrays.asList("Tebourba", "Al-Ansarin", "Adh-Dhikila", "Al-Milaha", "Ahwaz Tebourba", "Ar-Raja'a", "Ash-Shuwaiki"));
            manouba.put("Al-Battan", Arrays.asList("Al-Battan", "Bourj At-Toumi", "Al-Maherin", "Al-Aroussiya"));
            manouba.put("Al-Jadida", Arrays.asList("Al-Jadida", "Al-Jadida Hachad", "Shawat", "Al-Mansoura", "Az-Zahira", "Al-Habibiya"));
            manouba.put("Al-Mornaghiya", Arrays.asList("Al-Mornaghiya", "Al-Mornaghiya Ash-Shamaliya", "20 Mars", "Bourguiba", "Al-Fajja", "Sidi Ali Al-Hattab", "Hamim", "Al-Bassatin"));
            manouba.put("Bourj El-Amri", Arrays.asList("Bourj El-Amri", "Manzel Al-Habib", "Bourj An-Nour", "Al-Musaideen"));
            manouba.put("Douar Hicher", Arrays.asList("Douar Hicher", "Khalid Ibn Al-Walid", "Hayy Ar-Riyadh", "Hayy An-Naseem", "Hayy Ash-Shabab"));

            tunisia.put("Manouba", manouba);
        }
    //nabeul

        static {
            Map<String, List<String>> nabeul = new HashMap<>();
            nabeul.put("Nabeul", Arrays.asList("Aswaq", "An-Nour", "Bir Shalouf", "Napolis", "Al-Hadayeq", "Al-Hadi Chaker"));
            nabeul.put("Dar Chaabane El Fehri", Arrays.asList("Dar Chaabane", "Al-Fahri", "Al-Freinin", "Amron"));
            nabeul.put("Bani Khair", Arrays.asList("Bani Khair", "Diar Ben Salem", "Al-Ma'moura", "Al-Somaa", "Al-Hilfaa"));
            nabeul.put("Qurba", Arrays.asList("Bani Ayash", "Qarat Sasi", "Diar Al-Hajjaj", "Qurba Ash-Sharqiya", "Qurba Al-Gharbiya", "Tazarka", "Boujreida", "Bouldine"));
            nabeul.put("Manzel Temim", Arrays.asList("Al-Wudyan", "Al-Raineen", "Bani Abdul Aziz", "As-Saqaliba", "Ali Al-Bahlawan", "At-Tayyib Al-Mahiri", "Manzel Har", "Asfour", "Al-Zidin"));
            nabeul.put("Mida", Arrays.asList("Tafloun", "Al-Mida", "Fartouna", "Um Dhuwail", "Lubna", "Al-Qarshin"));
            nabeul.put("Kelibia", Arrays.asList("Wadi Al-Khatf", "Malloul", "Azmour", "Kelibia Ash-Sharqiya", "Kelibia Al-Gharbiya"));
            nabeul.put("Hammamet Al-Ghazaz", Arrays.asList("Hammamet Al-Ghazaz", "Dar Al-Oloush", "Harat Ash-Sha'ara", "Wazdra"));
            nabeul.put("Al-Hawariya", Arrays.asList("Al-Hawariya Al-Jawfiya", "Al-Hawariya Al-Qibliya", "Sahib Al-Jabal Al-Jawfiya", "Sahib Al-Jabal Al-Qibliya", "Boukhrim", "Tazgran Ash-Sharqiya", "Tazgran Al-Gharbiya", "Zawiyat Al-Muqayis"));
            nabeul.put("Takelsa", Arrays.asList("Wadi Al-Abid", "Bir Zit", "Al-A'rima", "Takelsa Al-Jawfiya", "Takelsa Al-Wusta"));
            nabeul.put("Suleiman", Arrays.asList("Al-Mirisa", "Ash-Sharifat", "Bouchray", "Suleiman", "Suleiman Al-Janubi"));
            nabeul.put("Manzel Bouzelfa", Arrays.asList("Damus Al-Haja", "Ar-Rahma", "Manzel Bouzelfa Al-Jawfiya", "Manzel Bouzelfa Al-Qibliya", "Manzel Bouzelfa Al-Gharbiya"));
            nabeul.put("Bani Khaled", Arrays.asList("Bani Khaled Al-Jawfiya", "Bani Khaled Ash-Sharqiya", "Bani Khaled Al-Qibliya", "Zawiyat Al-Jadidi", "Al-Qubba Al-Kabira", "Bir Drassen"));
            nabeul.put("Qarembaliya", Arrays.asList("Funduq Al-Jadid", "Samaash", "Niano", "Turki", "Khankat Al-Hajjaj", "Qarembaliya Ash-Sharqiya", "Qarembaliya Al-Gharbiya", "Jabal Tarif", "Ain Tabarnuq"));
            nabeul.put("Bou'arqoub", Arrays.asList("Sidi Az-Zaher", "Al-Mashrouha", "Burg Hafidh", "Bou'arqoub Al-Jawfiya", "Bou'arqoub Al-Qibliya", "Bali", "Al-Khrouba"));
            nabeul.put("Hammamet", Arrays.asList("Sidi Al-Jadidi", "Al-Atrash", "Bir Burqiba", "Baraka As-Sahil", "Yasmin Hammamet", "Hammamet Al-Jawfiya", "Hammamet Ash-Sharqiya", "Hammamet Al-Gharbiya", "Al-Mirazqa"));

            tunisia.put("Nabeul", nabeul);
        }
    //ben Arous

        static {
            Map<String, List<String>> benArous = new HashMap<>();
            benArous.put("Ben Arous", Arrays.asList("Ben Arous Ash-Sharqiya", "Hayy Ibn Arfa", "Al-Mahiri", "Ben Arous Al-Gharbiya", "Sidi Ben Arous", "Hayy Al-Iskan"));
            benArous.put("New City", Arrays.asList("Al-Madina Al-Jadida 1", "Al-Madina Al-Jadida 2", "Sidi Misbah", "Al-Yasminat", "Ar-Rabita"));
            benArous.put("Mourouj", Arrays.asList("Mourouj 1", "Mourouj 3", "Mourouj 4", "Mourouj 5", "Bir Al-Qas'a", "Farhat Hachad"));
            benArous.put("Hammam Al-Anf", Arrays.asList("Hammam Al-Anf Al-Madina", "Hammam Al-Anf Al-Madina 2", "Hammam Al-Anf Boukornine", "Farhat Hachad", "Hammam Al-Anf Al-Mal'ab", "Hayy Muhammad Ali"));
            benArous.put("Hammam Chott", Arrays.asList("Bir Al-Bay", "Burg As-Sidriya", "Hammam Al-Chott"));
            benArous.put("Boumehll Al-Bassatin", Arrays.asList("Boumehll", "Al-Bassatin", "Al-Bassatin Al-Gharbiya", "Shalah"));
            benArous.put("Zahra", Arrays.asList("Zahra Al-Madina", "Hayy Al-Habib", "18 Janvier", "Burg Al-Wazir"));
            benArous.put("Rades", Arrays.asList("Rades Al-Madina", "Rades Al-Milaha", "Al-Tayyib Al-Mahiri", "Rades Ramada", "Mongi Slim", "Rades Al-Ghaba", "Rades Melian", "Nobo"));
            benArous.put("Mogrine", Arrays.asList("Mogrine Al-Ulya", "Mogrine Ar-Riyadh", "Jawhara", "Manzel Mabrouk", "Mogrine Shaker", "Mogrine Shaker 2", "Sidi Rzeiq", "Sidi Rzeiq 2"));
            benArous.put("Mohamedia", Arrays.asList("Mohamedia", "Mongi Slim", "Hayy As-Sa'ada", "Hayy An-Naseem", "Sidi Faraj"));
            benArous.put("Fouchana", Arrays.asList("Fouchana", "Hayy Al-Mustaqbal", "Al-Hadab", "Al-Maghira", "Na'ssan", "Shabda", "Douar Al-Housh"));
            benArous.put("Mornag", Arrays.asList("Mornag", "Mornag Al-Gharbiya", "Al-Khalidiya", "Az-Zawiya", "Jabal Ar-Rasas", "Sidi Salem Al-Qarsi", "Al-Kubouti", "Ain Raqad", "Al-Qanna", "Sidi Sa'id", "As-Salam", "Ar-Risala", "Udhina", "Al-Qusaybi"));

            tunisia.put("Ben Arous", benArous);
        }
    //Bizerte

        static {
            Map<String, List<String>> bizerte = new HashMap<>();
            bizerte.put("Bizerte North", Arrays.asList("Hassan Al-Nouri", "Al-Habib Boukhtifa", "Al-Kornich", "Al-Madina", "Sheikh Idris", "Al-Qanal", "Boubaker Bakir", "Ain Mariam", "Al-Habib Al-Haddad", "Al-Mu'tamar", "Al-Hanaa", "15 October", "Jazirat Jalta"));
            bizerte.put("Jarzouna", Arrays.asList("Jarzouna Al-Gharbiya", "Jarzouna Al-Sharqiya", "Jarzouna Al-Shamaliya", "Jarzouna Al-Janubi"));
            bizerte.put("Bizerte South", Arrays.asList("Taskrayya", "Farhat Hachad", "Marinisa", "Hishir", "Sidi Amer", "Al-Lawata", "Bab Matar", "Hayy Al-Jalaa", "Al-Masida", "Sidi Ahmed"));
            bizerte.put("Sijnen", Arrays.asList("Sijnen", "Al-Ma'aliya", "Al-Ababisa", "Al-Hashashina", "Al-Sahabna", "Sidi Mashriq", "Amaden", "Al-Mushariqa"));
            bizerte.put("Joumine", Arrays.asList("Awlad Ghanem", "Al-Saman", "Al-Shanana", "Tahent", "Kaf Ghrab", "Balrais", "Al-Tawajniya", "Bazzina", "Ruwaha"));
            bizerte.put("Mateur", Arrays.asList("Mateur", "Ahwaz Mateur", "Mateur Al-Janubiya", "Hayy Al-Nasr", "Nafat", "Hayy Al-Sadaqa", "Tarqash", "Arab Majour", "Bahiya", "Bumkhayla"));
            bizerte.put("Ghazala", Arrays.asList("Ghazala", "Al-Arab", "Al-Dawawda", "Hishad", "Awlad Al-May", "Sidi Issa", "Ruqab", "Bujrayr", "Sidi Mansour"));
            bizerte.put("Manzel Bourguiba", Arrays.asList("Al-Najah 1", "Al-Najah 2", "Qubtna 1", "Qubtna 2", "Hayy Al-Thawra", "Al-Madina", "Al-Shalaghmiya", "Hayy Al-Hada'iq"));
            bizerte.put("Tinja", Arrays.asList("Tinja", "Qanqla", "Al-Za'arur"));
            bizerte.put("Utique", Arrays.asList("Utique", "Utique Al-Jadida", "Al-Basbasia", "Al-Huwaid", "Al-Mabtuh", "Ain Ghalal", "Sidi Osman", "Bash Hanaba"));
            bizerte.put("Ghar Al-Milh", Arrays.asList("Ghar Al-Milh", "Bajo", "Aujja", "Al-Zawawin"));
            bizerte.put("Manzel Jemil", Arrays.asList("Manzel Jemil Ash-Sharqiya", "Manzel Jemil Al-Gharbiya", "Manzel Abdul Rahman Ash-Sharqiya", "Manzel Abdul Rahman Al-Gharbiya", "Al-Azeib"));
            bizerte.put("Al-Alya", Arrays.asList("Sidi Ali Ash-Shabab", "Al-Alya Ash-Shamaliya", "Al-Alya Al-Janubiya", "Al-Khitamin"));
            bizerte.put("Ras Jebel", Arrays.asList("Ras Jebel Ash-Shamaliya", "Ras Jebel Al-Janubiya", "Matlin", "Matlin Al-Gharbiya", "Sounen", "Rifraf", "Al-Qarya"));

            tunisia.put("Bizerte", bizerte);
        }
    //zaghouane

        static {
            Map<String, List<String>> zaghouane = new HashMap<>();
            zaghouane.put("Zaghouan", Arrays.asList("Zaghouan Al-Madina", "Zaghouan Al-Shamaliya", "Zaghouan Al-Janubiya", "Bir Halima", "Maqrin", "Jemila", "Al-Aitha", "Ain As-Sabun", "Wadi Az-Zait"));
            zaghouane.put("Az-Zreba", Arrays.asList("Al-Jawf Al-Sharqiya", "Al-Jawf Al-Gharbiya", "Az-Zreba Al-Hammam Al-Janubiya", "Az-Zreba Al-Hammam Al-Shamaliya", "Az-Zreba Al-Qarya", "Bousheir", "Jradou", "Ain Al-Batria"));
            zaghouane.put("Bir Mashriqa", Arrays.asList("Bir Mashriqa", "Bir Mashriqa Al-Mahatta", "Dalail Al-Arous", "Samnja", "Jabal Al-Wasat", "Ain As-Safsaf", "Bousha", "Ain Askar"));
            zaghouane.put("El-Fahs", Arrays.asList("Ahwaz El-Fahs", "Jougar", "Bir Maqra", "Um Al-Abwab", "Awlad Az-Zawabi", "Al-Fahs", "Al-Droua", "Al-Ghrifat", "Bint Saydan", "Al-Amaim Ash-Shamaliya", "Al-Amaim Al-Janubiya", "Wadi Al-Khudra", "Tlal As-Salhi"));
            zaghouane.put("Nadhour", Arrays.asList("Nadhour", "Ain Al-Batum", "Sawar", "Bir Ash-Shawash", "Sogas"));
            zaghouane.put("Swaaf", Arrays.asList("Swaaf Al-Sharqiya", "Swaaf Al-Gharbiya", "Al-Hamira", "Al-Dhaghafila Ash-Sharqiya", "Al-Dhaghafila Al-Gharbiya"));

            tunisia.put("Zaghouane", zaghouane);
        }
    //sousse

        static {
            Map<String, List<String>> sousse = new HashMap<>();
            sousse.put("Sousse Al-Madina", Arrays.asList("Boujaafar", "Al-Madina", "Ali Al-Belhawan", "Mohamed Maarouf", "Khezama"));
            sousse.put("Az-Zawiya Al-Qusaiba Ath-Thrayat", Arrays.asList("Zawiyat Sousse", "Qusaiba Sousse", "Ath-Thrayat"));
            sousse.put("Sousse Ar-Riyadh", Arrays.asList("Az-Zohour", "Hayy Ar-Riyadh", "Hammam Maarouf"));
            sousse.put("Sousse Jawhara", Arrays.asList("Wadi Baliban", "Sahloul", "Hachad", "Al-Hadi Chaker", "Bouhsina", "Mohamed Al-Qoroui"));
            sousse.put("Sousse Sidi Abd Al-Hamid", Arrays.asList("At-Tayyeb Al-Mahiri", "Ibn Khaldoun", "Qusaiba Ash-Shatt", "Sidi Abd Al-Hamid"));
            sousse.put("Hammam Sousse", Arrays.asList("Al-Madina", "El-Kantaoui", "Bir Moussa", "Sahloul", "Al-Ghrabi"));
            sousse.put("Akouda", Arrays.asList("Akouda Ash-Sharqiya", "Akouda Al-Gharbiya", "Chott Mariem", "Chott Ar-Rumman", "Al-Faqa'iya", "At-Tantana"));
            sousse.put("Al-Qal'a Al-Kubra", Arrays.asList("Al-Jaraba", "Az-Za'arana Al-Gharbiya", "Az-Za'arana Al-Sharqiya", "Awlad Mohamed", "As-Sadd Al-Gharbi", "Baloum"));
            sousse.put("Sidi Bou Ali", Arrays.asList("Sidi Bou Ali", "As-Sadd Al-Qabli", "As-Sadd Al-Jawfi", "Ash-Shouisha", "Wirma", "Manzel Al-Mahatta", "Al-Mahadhba"));
            sousse.put("Hergla", Arrays.asList("Hergla", "Al-Aryabat", "As-Souih"));
            sousse.put("An-Nefida", Arrays.asList("An-Nefida", "Al-Firada", "Qarimit Ash-Sharqiya", "Qarimit Al-Gharbiya", "Ash-Shaqarniya", "Awlad Abdullah", "Takrouna", "Manzel Fatih", "Al-Qarsi", "Ain Madhakar", "Heishr", "Manzel Dar Blaw'ar", "Marabit Hachad"));
            sousse.put("Bouficha", Arrays.asList("Bouficha", "Wadi Al-Khroub", "Sidi Khalifa", "As-Safha", "Sidi Said", "Ain Ar-Rahma", "Al-Mithalyth", "As-Salloum", "Sidi Matar"));
            sousse.put("Kandahar", Arrays.asList("Kandahar", "Al-Bir Al-Jadid", "Al-Ballama", "Al-Bashashma", "Awlad Al-Abed", "Al-Qamata", "Awlad Amer"));
            sousse.put("Sidi Al-Hani", Arrays.asList("Sidi Al-Hani Al-Markaziyya", "Sidi Al-Hani Al-Gharbiya", "Sidi Al-Hani Al-Janubiya", "Awlad Ali Belhani", "Krousiya Al-Gharbiya", "Krousiya Al-Markaziyya"));
            sousse.put("Miskaen", Arrays.asList("At-Tawara Ash-Shamaliya", "At-Tawara Al-Janubiya", "Al-Jadidiyeen", "Al-Jabaliyin", "Al-Habib Thamer", "Al-Mardin", "Al-Mana'ama", "Al-Gharbiyeen", "Al-Kana'is", "Al-Qabliyeen", "An-Nour", "Al-Furadi", "Al-Barajin", "Beni Rabi'a", "Beni Klthoum", "An-Najajara", "Al-Masa'ideen"));

            tunisia.put("Sousse", sousse);
        }
    //monastir

        static {
            Map<String, List<String>> monastir = new HashMap<>();
            monastir.put("Al-Qal'a As-Sughra", Arrays.asList("Al-Qal'a As-Sughra Ash-Sharqiya", "Al-Qal'a As-Sughra Hachad", "Al-Qal'a As-Sughra Al-Madina", "An-Naqr", "Wadi Wilaya"));
            monastir.put("Al-Munastir", Arrays.asList("Al-Madina", "Al-Madina 2", "Bab Al-Gharbi", "Ar-Rabit", "Al-Haliya", "Al-Haliya 2", "Saqqanis", "Khenis", "Khenis Ash-Shamaliya"));
            monastir.put("Al-Wardanin", Arrays.asList("Al-Wardanin Ash-Shamaliya", "Al-Wardanin Al-Janubiya", "Manzel Khayr", "Sidi Bou Othman", "Wadi Al-Jabis"));
            monastir.put("As-Sahalin", Arrays.asList("As-Sahalin Ash-Sharqiya", "As-Sahalin Al-Gharbiya", "Sidi Amer", "Mu'tamir", "Masjid Isa"));
            monastir.put("Zarmadin", Arrays.asList("Az-Zawgha", "Manzel Al-Hayat", "Al-Milishat", "Zarmadin Ash-Shamaliya", "Zarmadin Al-Janubiya"));
            monastir.put("Bani Hassan", Arrays.asList("Bani Hassan Al-Qabliya", "Bani Hassan Al-Jawfiya", "Hatem", "Al-Janahiya", "Al-Ghanada"));
            monastir.put("Jamal", Arrays.asList("Jamal Al-Qabliya", "Jamal Al-Jawfiya", "Jamal Ash-Sharqiya", "Jamal Al-Gharbiya", "Zawiyat Qantash", "Bir At-Tayyeb", "Manzel Kamil", "Al-Hadadra", "At-Tayyara"));
            monastir.put("Benguela", Arrays.asList("Benguela", "Benguela Al-Gharbiya", "Al-Manara", "Manzel An-Nour", "Al-Masdur", "Manzel Harb"));
            monastir.put("Al-Maknin", Arrays.asList("Al-Maknin Ash-Sharqiya", "Al-Maknin Al-Qabliya", "Al-Maknin Al-Jawfiya", "Ras Al-Wadi", "Al-Maknin Al-Gharbiya", "Khayr Ad-Din", "Sidi Binur", "Manzel Farsi", "Ash-Sharaahil", "Amira Al-Fuhloul", "Amira Al-Hajjaj", "Amira At-Tawazra", "Amira At-Tawazra Al-Janubiya"));
            monastir.put("Al-Baqalta", Arrays.asList("Al-Baqalta Ash-Shamaliya", "Al-Baqalta Al-Janubiya", "Al-Baqalta Ash-Sharqiya", "Al-Baghadi"));
            monastir.put("At-Tablah", Arrays.asList("Homat As-Souq", "Al-Fadhlin", "Al-Ayasha", "As-Sukrin", "Boudris"));
            monastir.put("Qasr Hilal", Arrays.asList("Ayad", "Sawa", "Buzwita", "Hayy Ar-Riyadh"));
            monastir.put("Qusaiba Al-Midioni", Arrays.asList("Qusaiba Al-Midioni", "Tawza", "Banan Al-Qabliya", "Banan Al-Jawfiya", "Boudar"));
            monastir.put("Sayada Lamta Bouhjar", Arrays.asList("Sayada Ash-Sharqiya", "Sayada Al-Gharbiya", "Lamta", "Bouhjar"));

            tunisia.put("Monastir", monastir);
        }
    //mahdiya

        static {
            Map<String, List<String>> mahdia = new HashMap<>();
            mahdia.put("Mahdia", Arrays.asList("Mahdia", "Zuwila", "Zuwila Al-Janubiya", "Rjish", "Rjish Al-Janubiya", "Sheiba", "As-Saad", "Al-Jawada", "Az-Zahra", "Az-Zuqana", "Hayboun", "Ar-Raml", "Al-Hakayma Ash-Sharqiya", "Al-Hakayma Al-Gharbiya"));
            mahdia.put("Boumardas", Arrays.asList("Boumardas", "Al-Hous", "Karkar", "Az-Zarata", "Ar-Rawadi", "Ash-Shawariya", "Bohalal Al-Ali Al-Qabliya", "Bohalal Al-Ali Al-Jawfiya", "Manzil Hamza"));
            mahdia.put("Awlad Ash-Shamkh", Arrays.asList("Awlad Ash-Shamkh Al-Janubiya", "Awlad Ash-Shamkh Al-Shamaliya", "Awlad Omar", "Ash-Shuhaymat Al-Shamaliya", "Al-Ajilat", "As-Samra", "Bouslim", "Al-Maharza Al-Shamaliya"));
            mahdia.put("Shurbane", Arrays.asList("Shurbane", "Al-Mu'ati", "Ash-Shahda Al-Qabliya", "Ash-Shahda Ash-Sharqiya", "Al-Qawasem Al-Gharbiya", "Al-Qawasem Ash-Sharqiya", "Ash-Sharaf", "Al-Qardha Al-Gharbiya", "Al-Qardha Ash-Sharqiya", "Awlad Al-Hanashi"));
            mahdia.put("Habira", Arrays.asList("Habira", "Manzil Hachad", "Ar-Ruqayqa", "Ash-Shahda Al-Gharbiya", "Al-Maharza Al-Janubiya"));
            mahdia.put("As-Sawasi", Arrays.asList("As-Sawasi", "As-Sayida", "Sidi An-Nasir", "Sidi Zaid", "Bohalal", "Ash-Sharishira", "Al-Kassasiba", "Az-Za'irat", "Awlad Moulahim Al-Janubiya", "Awlad Moulahim Al-Gharbiya", "Ash-Shuhaymat Al-Qabliya"));
            mahdia.put("Al-Jam", Arrays.asList("Az-Zawiya", "Al-Murabitin", "Riyad Bohalal", "Al-Aitha", "Al-Mishalat", "Az-Zaghbana", "At-Tawahirya", "Al-Ababsa", "At-Tilalasa", "Al-Ashaba"));
            mahdia.put("Ash-Shaba", Arrays.asList("Ash-Shaba Al-Shamaliya", "Ash-Shaba Al-Janubiya", "As-Sa'afaat"));
            mahdia.put("Melloulch", Arrays.asList("Melloulch", "Al-Aitha", "Al-Mansura", "Bin Hussein", "Sidi Abdul Aziz"));
            mahdia.put("Sidi Alwan", Arrays.asList("Sidi Alwan Al-Gharbiya", "Sidi Alwan Ash-Sharqiya", "Zarda", "Saqiyat Al-Khadim", "Al-Basatin", "Wadi Bajja Al-Janubiya", "Wadi Bajja Al-Shamaliya", "Zalba Ash-Sharqiya", "Zalba Al-Gharbiya", "An-Nouza", "Wadi Qalat", "As-Saada"));
            mahdia.put("Qusur As-Saf", Arrays.asList("Al-Qasr", "Qusur As-Saf Al-Riyad", "Al-Qataneen", "Qusur As-Saf At-Taqaddum", "Salqta", "Al-Ghadabna", "Awlad Saleh", "Sidi Asakir Al-Gharbiya", "Ar-Rasharsha", "Al-Husaynat", "Al-Barada Al-Janubiya", "Al-Barada Al-Gharbiya"));

            tunisia.put("Mahdia", mahdia);
        }}
