// Auto-gegenereerd door gen_dart.py
// ignore_for_file: constant_identifier_names, lines_longer_than_80_chars

class SpelerDetail {
  final int id;
  final String naam;
  final String initialen;
  final String geslacht;
  final int ranking;
  final int verwachtRanking;
  final int wins;
  final int losses;
  final List<TournamentResult> toernooien;
  int get gespeeld => wins + losses;
  int get winPct => gespeeld > 0 ? (wins * 100 ~/ gespeeld) : 0;
  String get rankLabel => ranking > 0 ? "P\$ranking" : "P?";
  String get verwachtLabel => verwachtRanking > 0 ? "P\$verwachtRanking" : "P?";
  const SpelerDetail({required this.id,required this.naam,required this.initialen,
    required this.geslacht,required this.ranking,required this.verwachtRanking,
    required this.wins,required this.losses,required this.toernooien});
}
class TournamentResult {
  final String title;
  final String series;
  final String subtitle;
  final int wins;
  final int losses;
  final bool isInterclub;
  int get gespeeld => wins + losses;
  const TournamentResult({required this.title,required this.series,
    required this.subtitle,required this.wins,required this.losses,required this.isInterclub});
}
const List<SpelerDetail> kSpelerDetails = [
  SpelerDetail(id:1824780,naam:'\"s Heeren Yoni',initialen:'Y'',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1949802,naam:'Aerts Anne',initialen:'AA',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:751283,naam:'Aerts Katrien',initialen:'KA',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1728315,naam:'Alaerts Melissa',initialen:'MA',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:6,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Evelien Tielens • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Evelien Tielens • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:344610,naam:'Anthonis Gerd',initialen:'GA',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1782583,naam:'Bavin Iris',initialen:'IB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:343473,naam:'Bellens Hannah',initialen:'HB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1870430,naam:'Berlijn Iris',initialen:'IB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2007938,naam:'Beynaerts Cindy',initialen:'CB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1681832,naam:'Billen Karine',initialen:'KB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:587443,naam:'Bogaert Tirza',initialen:'TB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1571642,naam:'Bolle Annelies',initialen:'AB',geslacht:'V',ranking:50,verwachtRanking:50,wins:2,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Van den Bulck Sarah • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Van Looy Liesbeth • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Pypen Lien • poule • 25 jan 2026',wins:0,losses:0,isInterclub:false)]),
  SpelerDetail(id:1812632,naam:'Boon Fleur',initialen:'FB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1790250,naam:'Borgilion Nathalie',initialen:'NB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1739456,naam:'Bosschaerts Hannah',initialen:'HB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1951006,naam:'Bringmans Anke',initialen:'AB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1900756,naam:'Bruyninckx Klaartje',initialen:'KB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1816961,naam:'Buelens Carla',initialen:'CB',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:479616,naam:'Carpentier Pascale',initialen:'PC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1511937,naam:'Casseau Axelle',initialen:'AC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1822665,naam:'Cauberghs Kelly',initialen:'KC',geslacht:'V',ranking:50,verwachtRanking:200,wins:16,losses:3,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Pavlik Jelena • finale • 4 jan 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Pavlik Jelena • finale • 11 jan 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD1
',subtitle:'met Pavlik Jelena • 1/2 finale • 15 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Pavlik Jelena • 1/2 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1785177,naam:'Christel Pauwels',initialen:'PC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true)]),
  SpelerDetail(id:1790759,naam:'Claes Charlie',initialen:'CC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1498941,naam:'Cleynen Noor',initialen:'NC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1802061,naam:'Cloetens Liselotte',initialen:'LC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1941531,naam:'Coeckelberghs Elise',initialen:'EC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1956950,naam:'Coeckelberghs Marthe',initialen:'MC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1736503,naam:'Coenen Nathalie',initialen:'NC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:400004,naam:'Coremans Marianne',initialen:'MC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725401,naam:'Cortens Nora',initialen:'NC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:516120,naam:'Costers Katleen',initialen:'KC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1655182,naam:'Croimans Inte',initialen:'IC',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1778874,naam:'Danckaerts Tania',initialen:'TD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1962927,naam:'Daniels Ylke',initialen:'YD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1822462,naam:'Dankaerts Nina',initialen:'ND',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1625294,naam:'De Block Emma',initialen:'ED',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1809280,naam:'De Camps Conny',initialen:'CD',geslacht:'V',ranking:50,verwachtRanking:50,wins:3,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true)]),
  SpelerDetail(id:1918637,naam:'De Greef Laura',initialen:'LD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1764452,naam:'De Keyser Lotte',initialen:'LD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1585474,naam:'De Letter Lesley',initialen:'LD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1621680,naam:'De Smet Hetti',initialen:'HD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1861029,naam:'Debecker Sofie',initialen:'SD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1869610,naam:'Deckx Fien',initialen:'FD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1949975,naam:'Delang Pauline',initialen:'PD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1918639,naam:'Delen Ann',initialen:'AD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1246802,naam:'Deliever Maud',initialen:'MD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1989390,naam:'Demaerschalk Amber',initialen:'AD',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1623933,naam:'Desmet Marie',initialen:'MD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1648468,naam:'Dhondt Zoé',initialen:'ZD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1815855,naam:'Dillen Lori',initialen:'LD',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1979064,naam:'Engels Kato',initialen:'KE',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1515067,naam:'Enis Jasmien',initialen:'JE',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1504739,naam:'Eraly Paulien',initialen:'PE',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1962855,naam:'Evelien Tielens',initialen:'TE',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:6,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Alaerts Melissa • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Alaerts Melissa • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1923863,naam:'Everaerts Marijke',initialen:'ME',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1293234,naam:'Evrard Zoé',initialen:'ZE',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1896685,naam:'Feyens Anka',initialen:'AF',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:25783,naam:'Finne Marie-France',initialen:'MF',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2001052,naam:'Fortan Jeroen',initialen:'JF',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1948976,naam:'Garmyn Jana',initialen:'JG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1576260,naam:'Gemoets Christel',initialen:'CG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629989,naam:'Geyskens Emmelien',initialen:'EG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1923852,naam:'Godts Pixie',initialen:'PG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2002053,naam:'Goethuys Eva',initialen:'EG',geslacht:'V',ranking:50,verwachtRanking:50,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true)]),
  SpelerDetail(id:1694441,naam:'Goossens Annelies',initialen:'AG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1794392,naam:'Gosselain Jennifer',initialen:'JG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2010719,naam:'Grauls Karen',initialen:'KG',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2008387,naam:'Hendrickx Wendy',initialen:'WH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1767531,naam:'Hendrix Gitta',initialen:'GH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1621469,naam:'Heremans Peggy',initialen:'PH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1919221,naam:'Hoebrechts Els',initialen:'EH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1674743,naam:'Hof June',initialen:'JH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1633337,naam:'Hugaerts Tina',initialen:'TH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:552925,naam:'Huysmans Fabienne',initialen:'FH',geslacht:'M',ranking:50,verwachtRanking:50,wins:0,losses:3,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Mertens Cindy • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1711371,naam:'Hye Zita',initialen:'ZH',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1620078,naam:'Jacobs Kristien',initialen:'KJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1966123,naam:'Jacquemyn Chabeli',initialen:'CJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Vandeweege Céderic • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Vanautgaerden Evelyne • poule • 8 feb 2026',wins:0,losses:0,isInterclub:false)]),
  SpelerDetail(id:1796629,naam:'Jaenen Ann',initialen:'AJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1918634,naam:'Janssens Kim',initialen:'KJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1810908,naam:'Janssens Veerle',initialen:'VJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1579253,naam:'Jochmans Eva',initialen:'EJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1646616,naam:'Jonckers Karen',initialen:'KJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1633285,naam:'Jordens Lin',initialen:'LJ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1825143,naam:'Kelchtermans Sanne',initialen:'SK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1390873,naam:'Kennes Ans',initialen:'AK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1716480,naam:'Kerremans An',initialen:'AK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1956811,naam:'Keustermans Sarah',initialen:'SK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1825141,naam:'Knevels Kristel',initialen:'KK',geslacht:'V',ranking:50,verwachtRanking:50,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:465659,naam:'Knight Inne',initialen:'IK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1763104,naam:'Kurucu Aysun',initialen:'AK',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:614943,naam:'Leen Van Peel',initialen:'PL',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725716,naam:'Lenders Sabine',initialen:'SL',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1741630,naam:'Lermusiaux Eveline',initialen:'EL',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1732207,naam:'Luyten Emmelien',initialen:'EL',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1742714,naam:'Luyten Liezelot',initialen:'LL',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1637461,naam:'Macken An',initialen:'AM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1953342,naam:'Maes Lissa',initialen:'LM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1738803,naam:'Marijke Van Steenbergen',initialen:'SM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1648572,naam:'Masala Cleo',initialen:'CM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1735116,naam:'Meheus Leen',initialen:'LM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1862596,naam:'Meijs Elien',initialen:'EM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:147211,naam:'Mertens Cindy',initialen:'CM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:3,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Huysmans Fabienne • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:950020,naam:'Meurrens Finne',initialen:'FM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:950019,naam:'Meurrens Fleur',initialen:'FM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1919334,naam:'Mombaerts Karen',initialen:'KM',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1924866,naam:'Nagels Annelies',initialen:'AN',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1911112,naam:'Nakaguje Margret',initialen:'MN',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:910460,naam:'Nijs Febe',initialen:'FN',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:910459,naam:'Nijs Lenthe',initialen:'LN',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1685995,naam:'Oosterbaan Stien',initialen:'SO',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1641764,naam:'Palmers Els',initialen:'EP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1804936,naam:'Pardon Karen',initialen:'KP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1920403,naam:'Peeters Jente',initialen:'JP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:95291,naam:'Peeters Sally',initialen:'SP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1763102,naam:'Pekoz Aysegul',initialen:'AP',geslacht:'V',ranking:50,verwachtRanking:100,wins:9,losses:4,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Esma Mutlu • finale • 11 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Pekoz Omer • 1/2 finale • 15 feb 2026',wins:4,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Pekoz Omer • 1/4 finale • 8 feb 2026',wins:1,losses:3,isInterclub:false)]),
  SpelerDetail(id:1751391,naam:'Pierre Agnes',initialen:'AP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:122238,naam:'Piot Anse',initialen:'AP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1861028,naam:'Pollaris Anouk',initialen:'AP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1861026,naam:'Pollaris Lana',initialen:'LP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1728316,naam:'Portauwe Annabel',initialen:'AP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:677104,naam:'Pypen Lien',initialen:'LP',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Bolle Annelies • poule • 25 jan 2026',wins:0,losses:0,isInterclub:false)]),
  SpelerDetail(id:1956806,naam:'Raemaekers Mieke',initialen:'MR',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1999972,naam:'Rao Anvi',initialen:'AR',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1999969,naam:'Rao Ashvi',initialen:'AR',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1873502,naam:'Rector Anja',initialen:'AR',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725402,naam:'Rens Lies',initialen:'LR',geslacht:'V',ranking:50,verwachtRanking:100,wins:19,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Salaets Nele • finale • 22 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Esma Mutlu • finale • 15 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Salaets Nele • finale • 1 feb 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Salaets Nele • 1/2 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:408493,naam:'Reweghs Riana',initialen:'RR',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1776587,naam:'Reyskens Sofie',initialen:'SR',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1649158,naam:'Salaets Nele',initialen:'NS',geslacht:'V',ranking:50,verwachtRanking:100,wins:13,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Rens Lies • finale • 22 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Rens Lies • finale • 1 feb 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Rens Lies • 1/2 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. HEIVELD',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:41684,naam:'Sanders Mireille',initialen:'MS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1740519,naam:'Sellekaerts Sofie',initialen:'SS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1764587,naam:'Smaelen Carla',initialen:'CS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1924481,naam:'Smolders Brenda',initialen:'BS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1582795,naam:'Smout Liesbet',initialen:'LS',geslacht:'V',ranking:50,verwachtRanking:100,wins:10,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Vijgen Riet • 1/2 finale • 11 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Urlings Ralph • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Vijgen Riet • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Urlings Ralph • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1622684,naam:'Stalmans Britt',initialen:'BS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1776581,naam:'Stalmans Karen',initialen:'KS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1883955,naam:'Stas Roos',initialen:'RS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1707194,naam:'Steenberghs Ingrid',initialen:'IS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1567446,naam:'Steeno Liesbet',initialen:'LS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:389575,naam:'Stroobant Sara',initialen:'SS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:676876,naam:'Strouven Sanne',initialen:'SS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'T.C. DE CHALET',series:'PD1
',subtitle:'met Melissa De Sousa • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:984332,naam:'Suskind Maia',initialen:'MS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:177348,naam:'Swillens Kathleen',initialen:'KS',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:407851,naam:'Tambeur Greet',initialen:'GT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:927608,naam:'Tans Heidi',initialen:'HT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1920462,naam:'Teppers Eveline',initialen:'ET',geslacht:'V',ranking:50,verwachtRanking:50,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:1823452,naam:'Theunis Sinja',initialen:'ST',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1504168,naam:'Thielens Riet',initialen:'RT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1776599,naam:'Thijs Dorien',initialen:'DT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1911592,naam:'Thys Julie',initialen:'JT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1911591,naam:'Thys Nina',initialen:'NT',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:629901,naam:'Timmermans Marielle',initialen:'MT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2007935,naam:'Timmermans Suzy',initialen:'ST',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1785112,naam:'Tobback Yolanda',initialen:'YT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1885981,naam:'Troukens Colette',initialen:'CT',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1267231,naam:'Troukens Jackie',initialen:'JT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:255298,naam:'Truyens Griet',initialen:'GT',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:105233,naam:'Van De Plas Stien',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1210971,naam:'Van Den Brande Ilse',initialen:'IV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1737974,naam:'Van Emelen Dorien',initialen:'DV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1923851,naam:'Van Goethem Uschi',initialen:'UV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1922362,naam:'Van Hemelen Katleen',initialen:'KV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1284779,naam:'Van Kerckhoven Sophie',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1834422,naam:'Van Landegem Sara',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1813293,naam:'Van Leeuw Els',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:863069,naam:'Van Limbergen Annelies',initialen:'AV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1649511,naam:'Van Linthoudt Ella',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1649510,naam:'Van Linthoudt Lola',initialen:'LV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725395,naam:'Van Loon Sien',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1656257,naam:'Van Looy Liesbeth',initialen:'LV',geslacht:'V',ranking:50,verwachtRanking:50,wins:1,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Bolle Annelies • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:613230,naam:'Van Meel Inge',initialen:'IV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:869583,naam:'Van Mellaert Liesbeth',initialen:'LV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1576853,naam:'Van Nerum Tine',initialen:'TV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1909751,naam:'Van Roie Lien',initialen:'LV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1812924,naam:'Van de Velde Sofie',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1797692,naam:'Van de loock Kristel',initialen:'KV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1643839,naam:'Van de velde Britte',initialen:'BV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1445492,naam:'Van den Bergh Sabine',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:333397,naam:'Van den Bulck Sarah',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:1,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Bolle Annelies • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1966120,naam:'Vanautgaerden Evelyne',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Jacquemyn Chabeli • poule • 8 feb 2026',wins:0,losses:0,isInterclub:false)]),
  SpelerDetail(id:1825259,naam:'Vande Reyde Tamara',initialen:'TV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1776584,naam:'Vandebrouck Marjan',initialen:'MV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1847551,naam:'Vanderveken Sarah',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:791021,naam:'Vanhuylenbroeck Patricia',initialen:'PV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:469723,naam:'Vanmaele Michelle',initialen:'MV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2003823,naam:'Vannoppen Stephanie',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1787664,naam:'Vanschoubroek Els',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1869618,naam:'Vanwezer Ann',initialen:'AV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1910244,naam:'Verbeeck Ans',initialen:'AV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1838726,naam:'Verhaeghe Elise',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:199244,naam:'Vermaelen Mia',initialen:'MV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1655248,naam:'Vermeulen Hilde',initialen:'HV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1764241,naam:'Vermeylen Els',initialen:'EV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:348730,naam:'Verreck Karine',initialen:'KV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:556932,naam:'Vervoort Annelies',initialen:'AV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629888,naam:'Vijgen Riet',initialen:'RV',geslacht:'V',ranking:50,verwachtRanking:100,wins:9,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD5
',subtitle:'met Smout Liesbet • 1/2 finale • 11 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Van Aerde Steven • 1/2 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Smout Liesbet • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1818392,naam:'Vinagre Calima',initialen:'CV',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1818418,naam:'Vinagre Cosima',initialen:'CV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1851176,naam:'Vos Carine',initialen:'CV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1777643,naam:'Vuerinckx Sarah',initialen:'SV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1020669,naam:'Weckhuysen Liana',initialen:'LW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1825047,naam:'Weckx Sofie',initialen:'SW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1829698,naam:'Wijns Lynne',initialen:'LW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1900757,naam:'Willems Katrien',initialen:'KW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611136,naam:'Willems Kelly',initialen:'KW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1970392,naam:'Wittemans Quinne',initialen:'QW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1860612,naam:'Wollants Louise',initialen:'LW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:554859,naam:'Wuyts Emma',initialen:'EW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:863068,naam:'Wuyts Mila',initialen:'MW',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629987,naam:'XGoossens XKatrien.',initialen:'XX',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1778531,naam:'Zandecki Nina',initialen:'NZ',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:598009,naam:'van Amsterdam Marije',initialen:'MV',geslacht:'V',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1868736,naam:'van Hemelen Ona',initialen:'OV',geslacht:'U',ranking:50,verwachtRanking:50,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1878374,naam:'Aaron Aaron',initialen:'AA',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:577429,naam:'Adriaens Michaël',initialen:'MA',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1787004,naam:'Adriaensen Otis',initialen:'OA',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1365357,naam:'Adriaensen Titus',initialen:'TA',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1649533,naam:'Alaerts Jill',initialen:'JA',geslacht:'V',ranking:100,verwachtRanking:200,wins:9,losses:15,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/6 matchen gewonnen',wins:3,losses:3,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD2
',subtitle:'met Hye Anaïs • 1/2 finale • 11 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Guilmot Léa • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Hye Anaïs • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. SMASH KERMT',series:'PD2
',subtitle:'met Dejaeger Cecile • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Caers Sam • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Dejaeger Cecile • poule • 15 mrt 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:344872,naam:'Alaerts Marischa',initialen:'MA',geslacht:'V',ranking:100,verwachtRanking:300,wins:13,losses:3,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Droogmans Mieke • finale • 18 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Deliever Danny • 1/2 finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Deliever Danny • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:567104,naam:'Alaerts Pascale',initialen:'PA',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1823083,naam:'Artinopoulos Nico',initialen:'NA',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1054119,naam:'Bakelants Bruce',initialen:'BB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1616806,naam:'Bakelants Kris',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1054118,naam:'Bakelants Lewis',initialen:'LB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:365196,naam:'Baute Linda',initialen:'LB',geslacht:'V',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Nys Els • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1638995,naam:'Becquet Kurt',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1574843,naam:'Beullens Kurt',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:4,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true)]),
  SpelerDetail(id:1610870,naam:'Beullens Mats',initialen:'MB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1606669,naam:'Beullens Senne',initialen:'SB',geslacht:'M',ranking:100,verwachtRanking:100,wins:5,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'5/5 matchen gewonnen',wins:5,losses:0,isInterclub:true)]),
  SpelerDetail(id:1706293,naam:'Beyens Maria Alejandra',initialen:'AB',geslacht:'V',ranking:100,verwachtRanking:200,wins:8,losses:5,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Oosters Emile • finale • 15 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Oosters Emile • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Beyens Noah • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1397186,naam:'Beynaerts Niel',initialen:'NB',geslacht:'M',ranking:100,verwachtRanking:200,wins:13,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Vanhemelen Tuur • finale • 25 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanhemelen Tuur • finale • 4 jan 2026',wins:5,losses:1,isInterclub:false)]),
  SpelerDetail(id:322153,naam:'Bierinckx Bart',initialen:'BB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1567947,naam:'Bollen Kris',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1990920,naam:'Bommisetty Abhinav',initialen:'AB',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1916815,naam:'Bommisetty Arnav',initialen:'AB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1619125,naam:'Bonroy Devon',initialen:'DB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2014165,naam:'Bonte Seb',initialen:'SB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1973167,naam:'Boon Ken',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Laeremans Johan • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1994513,naam:'Bouneb Sofian',initialen:'SB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:684128,naam:'Bouwens Paul',initialen:'PB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:1956743,naam:'Briers Lex',initialen:'LB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1660414,naam:'Broos Kristof',initialen:'KB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1867744,naam:'Broos Sem',initialen:'SB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1610647,naam:'Bruyninckx Tuur',initialen:'TB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1685991,naam:'Burgelman Sofie',initialen:'SB',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1318297,naam:'Buttiens Peter',initialen:'PB',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2004991,naam:'Calloens Kristof',initialen:'KC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:53331,naam:'Cappelle Joren',initialen:'JC',geslacht:'M',ranking:100,verwachtRanking:200,wins:6,losses:3,toernooien:[TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Desanghere Hannes • 1/2 finale • 25 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Desanghere Hannes • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1818439,naam:'Ceyssens Seppe',initialen:'SC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1654855,naam:'Cleuren Nele',initialen:'NC',geslacht:'V',ranking:100,verwachtRanking:100,wins:10,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'T.C. HEIVELD',series:'PD1
',subtitle:'met Kuppens Sofie • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Kuppens Sofie • 1/2 finale • 15 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Mortier Eva • 1/2 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Kuppens Sofie • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1956948,naam:'Coeckelberghs Kenneth',initialen:'KC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1637862,naam:'Cortens Stan',initialen:'SC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1403019,naam:'Corvers Arthur',initialen:'AC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1712944,naam:'Costermans Lowie',initialen:'LC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1699144,naam:'Costermans Niels',initialen:'NC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:882458,naam:'Croimans Ferre',initialen:'FC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1655188,naam:'Croimans Jenne',initialen:'JC',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:666168,naam:'Cuypers Vincent',initialen:'VC',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Raymaekers Jo • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1484044,naam:'Daenen Kim',initialen:'KD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:3,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Wouters Inge • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:220932,naam:'De Bisschop Tim',initialen:'TD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:42665,naam:'De Clerck Jonas',initialen:'JD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1861709,naam:'De Cock Sander',initialen:'SD',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1861712,naam:'De Cock Wouter',initialen:'WD',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1681829,naam:'De Coster Bruno',initialen:'BD',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Eykens Kris • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1907286,naam:'De Doncker Thomas',initialen:'TD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1747252,naam:'De vries Jeff',initialen:'JD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1227424,naam:'Dejonghe Len',initialen:'LD',geslacht:'M',ranking:100,verwachtRanking:100,wins:4,losses:1,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met De Mesmaeker Nico • 1/2 finale • 1 feb 2026',wins:4,losses:1,isInterclub:false)]),
  SpelerDetail(id:1246801,naam:'Deliever Rune',initialen:'RD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:290579,naam:'Demaerschalk Bart',initialen:'BD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:651522,naam:'Demia Joel',initialen:'JD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1650283,naam:'Dereze Gunther',initialen:'GD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1778873,naam:'Deroover Wim',initialen:'WD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1482390,naam:'Desanghere Hannes',initialen:'HD',geslacht:'M',ranking:100,verwachtRanking:200,wins:6,losses:3,toernooien:[TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Cappelle Joren • 1/2 finale • 25 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Cappelle Joren • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1977837,naam:'Deschryver David',initialen:'DD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1358011,naam:'Deseyn Dieter',initialen:'DD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1584246,naam:'Dhondt Kris',initialen:'KD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1648465,naam:'Dhondt Nio',initialen:'ND',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1637753,naam:'Dillen Storm',initialen:'SD',geslacht:'M',ranking:100,verwachtRanking:200,wins:22,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanhemelen Tuur • finale • 11 jan 2026',wins:7,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Vanhemelen Tuur • finale • 8 mrt 2026',wins:6,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanhemelen Tuur • finale • 15 feb 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Wouters Felix • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1924485,naam:'Donghi Kevin',initialen:'KD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1455680,naam:'Droogmans Mieke',initialen:'MD',geslacht:'V',ranking:100,verwachtRanking:100,wins:6,losses:0,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Alaerts Marischa • finale • 18 jan 2026',wins:6,losses:0,isInterclub:false)]),
  SpelerDetail(id:1778600,naam:'Dubru Niels',initialen:'ND',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1770100,naam:'Dumon Carolien',initialen:'CD',geslacht:'V',ranking:100,verwachtRanking:200,wins:16,losses:14,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD1
',subtitle:'met Vandewal Sabine • finale • 18 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Kuppens Sofie • finale • 4 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PG2
',subtitle:'met Jeroen Fortan • 1/2 finale • 25 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. WINTERSLAG',series:'PD1
',subtitle:'met Vandewal Sabine • 1/2 finale • 15 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD2
',subtitle:'met Vandewal Sabine • 1/4 finale • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. WIMBLEDON',series:'PD2
',subtitle:'met Vandewal Sabine • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Gruszkow Deborah • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1023398,naam:'Duruisseau Alexander',initialen:'AD',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1447631,naam:'Elsen Sven',initialen:'SE',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:632882,naam:'Eraly Frank',initialen:'FE',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1682511,naam:'Evrard Elias',initialen:'EE',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1610124,naam:'Eykens Kris',initialen:'KE',geslacht:'M',ranking:100,verwachtRanking:100,wins:7,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanderveken Yoni • 1/8 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanderveken Yoni • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met De Coster Bruno • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:978961,naam:'Florence Fugere',initialen:'FF',geslacht:'V',ranking:100,verwachtRanking:100,wins:5,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Mortier Eva • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vanstraelen Karen • 1/2 finale • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Vanstraelen Karen • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1729436,naam:'Frooninckx Boris',initialen:'BF',geslacht:'M',ranking:100,verwachtRanking:200,wins:16,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Kerkhoven Wim • 1/2 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Kerkhoven Wim • 1/2 finale • 1 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Jarne Wittemans • 1/4 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Jarne Wittemans • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Kerkhoven Wim • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1744188,naam:'Gebruers Cyriel',initialen:'CG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1985706,naam:'Gebruers Yves',initialen:'YG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1812322,naam:'Geerinckx Jonas',initialen:'JG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629988,naam:'Geyskens Lewis',initialen:'LG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1932594,naam:'Glorieux Delano',initialen:'DG',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1737060,naam:'Glorieux Jelsa',initialen:'JG',geslacht:'V',ranking:100,verwachtRanking:200,wins:17,losses:8,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Gruszkow Deborah • finale • 18 jan 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met van der Motte Annelies • 1/2 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PG1
',subtitle:'met Robin Glorieux • 1/2 finale • 25 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Robin Glorieux • 1/4 finale • 15 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Robin Glorieux • 1/2 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'VIVA PADEL BERLAAR',series:'PD2
',subtitle:'met van der Motte Annelies • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1811354,naam:'Goethuys Hans',initialen:'HG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1819721,naam:'Goethuys Kris',initialen:'KG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1438463,naam:'Goffart Robbe',initialen:'RG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:220682,naam:'Goffin Karolien',initialen:'KG',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:994878,naam:'Golsteyn Xander',initialen:'XG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1582518,naam:'Goossens Gert',initialen:'GG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1682500,naam:'Goossens Sandra',initialen:'SG',geslacht:'V',ranking:100,verwachtRanking:200,wins:8,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Wierinckx Kevin • 1/4 finale • 8 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PG1
',subtitle:'met Van Craeyevelt Philip • 1/2 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Gruszkow Jardena • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1823852,naam:'Goovaerts Jelle',initialen:'JG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1607294,naam:'Goovaerts Marc',initialen:'MG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1729131,naam:'Govaerts Tom',initialen:'TG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1634766,naam:'Goyens Miel',initialen:'MG',geslacht:'M',ranking:100,verwachtRanking:200,wins:12,losses:15,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'T.C. WIMBLEDON',series:'PH1
',subtitle:'met Vanhemelen Tuur • 1/2 finale • 22 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. WINTERSLAG',series:'PH2
',subtitle:'met De Ridder Lander • 1/2 finale • 8 mrt 2026',wins:2,losses:3,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PH1
',subtitle:'met Woittiez Sebastiaan • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met De Ridder Lander • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Wouters Felix • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'T.C. SMASH KERMT',series:'PH2
',subtitle:'met Brems Liam • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1634767,naam:'Goyens Wies',initialen:'WG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1874477,naam:'Groffils Rune',initialen:'RG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1982917,naam:'Grueso Alejandro',initialen:'AG',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:984726,naam:'Gruszkow Deborah',initialen:'DG',geslacht:'V',ranking:100,verwachtRanking:200,wins:13,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PD1
',subtitle:'met Vandewal Sabine • finale • 25 jan 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Glorieux Jelsa • finale • 18 jan 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'WINGFIELD',series:'PD1
',subtitle:'met Vandewal Sabine • finale • 11 jan 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Wierinckx Kevin • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Dumon Carolien • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1767588,naam:'Gruszkow Jardena',initialen:'JG',geslacht:'V',ranking:100,verwachtRanking:100,wins:3,losses:8,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD1
',subtitle:'met Shigehara Akiko • 1/2 finale • 18 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Bammens Sofie • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Goossens Sandra • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1586462,naam:'Haepers Jan',initialen:'JH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1822044,naam:'Hendrickx Kenneth',initialen:'KH',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true)]),
  SpelerDetail(id:502566,naam:'Hendrix Patrick',initialen:'PH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1156408,naam:'Heytens Lewis',initialen:'LH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1922818,naam:'Hombroeckx Nico',initialen:'NH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1615565,naam:'Hoppenbrouwers Michael Marcel',initialen:'MH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1947923,naam:'Horemans Gert',initialen:'GH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:942374,naam:'Hoste Lukas',initialen:'LH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1821601,naam:'Hye Raf',initialen:'RH',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1761640,naam:'Isayev Milen',initialen:'MI',geslacht:'M',ranking:100,verwachtRanking:200,wins:17,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Esma Mutlu • finale • 28 dec 2025',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Esma Mutlu • finale • 8 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Pekoz Omer • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1958208,naam:'Ivkov Stefan',initialen:'SI',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1911110,naam:'Jansegers Nathan',initialen:'NJ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1814554,naam:'Janssens Elias',initialen:'EJ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1822259,naam:'Janssens Jimmy',initialen:'JJ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2029232,naam:'Jarne Geens',initialen:'GJ',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:8,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PG1
',subtitle:'met Maes Karine • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Maes Karine • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Maes Karine • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:505064,naam:'Jarne Wittemans',initialen:'WJ',geslacht:'M',ranking:100,verwachtRanking:200,wins:14,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Frooninckx Boris • 1/4 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Hacour Jeremy • 1/4 finale • 18 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Der Gucht Ruben • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Frooninckx Boris • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH1
',subtitle:'met Hacour Jeremy • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Hacour Jeremy • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1341048,naam:'Jelle Alaerts',initialen:'AJ',geslacht:'M',ranking:100,verwachtRanking:300,wins:15,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Matthias Vermeiren • finale • 1 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Wijns Dennis • finale • 8 feb 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Wijns Dennis • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Matthias Vermeiren • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1826299,naam:'Jonckers Jo',initialen:'JJ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1407065,naam:'Kelchtermans Davy',initialen:'DK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1825142,naam:'Kelchtermans Mathias',initialen:'MK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1728124,naam:'Kelchtermans Steven',initialen:'SK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1953905,naam:'Keustermans Hugo',initialen:'HK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1772597,naam:'Keustermans Jens',initialen:'JK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1631045,naam:'Koekoeckx Leon',initialen:'LK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1577234,naam:'Koekoeckx Pieter',initialen:'PK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1631046,naam:'Koekoeckx Vince',initialen:'VK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1697934,naam:'Kottas Mathieu',initialen:'MK',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PH2
',subtitle:'met Kottas Rudy • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1001723,naam:'Kottas William',initialen:'WK',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1686539,naam:'Kuppens Sofie',initialen:'SK',geslacht:'V',ranking:100,verwachtRanking:200,wins:11,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Dumon Carolien • finale • 4 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. HEIVELD',series:'PD1
',subtitle:'met Cleuren Nele • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Cleuren Nele • 1/2 finale • 15 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Cleuren Nele • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1568402,naam:'Lachi Roel',initialen:'RL',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:96762,naam:'Laeremans Johan',initialen:'JL',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Boon Ken • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1567886,naam:'Lambeens Gino',initialen:'GL',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:1611518,naam:'Lambrechts Luc',initialen:'LL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:2004689,naam:'Lambrichts Maarten',initialen:'ML',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1640333,naam:'Laurens Thomas',initialen:'TL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:885653,naam:'Laurent Steven',initialen:'SL',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true)]),
  SpelerDetail(id:1791302,naam:'Lauwens Michel',initialen:'ML',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611008,naam:'Lemmens Ruben',initialen:'RL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629974,naam:'Lintermans Noah',initialen:'NL',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629972,naam:'Lintermans Tibo',initialen:'TL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1997950,naam:'Loddewykx Eden',initialen:'EL',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1664706,naam:'Loockx Andy',initialen:'AL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1633340,naam:'Loockx Cas',initialen:'CL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1713878,naam:'Loockx Mil',initialen:'ML',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1584091,naam:'Luyten Julian',initialen:'JL',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1770249,naam:'Luyten Lars',initialen:'LL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611381,naam:'Luyten Silvie',initialen:'SL',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:847982,naam:'Luyten Tristan',initialen:'TL',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1889259,naam:'Maerevoet Tijs',initialen:'TM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1750281,naam:'Maes Karine',initialen:'KM',geslacht:'V',ranking:100,verwachtRanking:100,wins:3,losses:13,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PG1
',subtitle:'met Jarne Geens • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD1
',subtitle:'met Wouters Inge • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Jarne Geens • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Jarne Geens • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1619486,naam:'Maes Linda',initialen:'LM',geslacht:'V',ranking:100,verwachtRanking:100,wins:3,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Verstraeten Ben • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Vannijvel Vanessa • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1724080,naam:'Mahy Stijn',initialen:'SM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1826106,naam:'Mammolito Laurenz',initialen:'LM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/4 matchen gewonnen',wins:0,losses:4,isInterclub:true)]),
  SpelerDetail(id:1693052,naam:'Mampay Jesse',initialen:'JM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1687799,naam:'Mantellina Carlo',initialen:'CM',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Raedemaekers Lisa • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PG1
',subtitle:'met Raedemaekers Lisa • poule • 15 feb 2026',wins:0,losses:0,isInterclub:false)]),
  SpelerDetail(id:834819,naam:'Massant Alexander',initialen:'AM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1952829,naam:'Matthias Vermeiren',initialen:'VM',geslacht:'M',ranking:100,verwachtRanking:200,wins:6,losses:6,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Jelle Alaerts • finale • 1 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Jelle Alaerts • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Thon Simon • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1818515,naam:'Meeus Matz',initialen:'MM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1826126,naam:'Melissa De Sousa',initialen:'SM',geslacht:'V',ranking:100,verwachtRanking:100,wins:8,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Triest Sarah • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PD1
',subtitle:'met Esma Mutlu • poule • 1 feb 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PD1
',subtitle:'met Triest Sarah • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. DE CHALET',series:'PD1
',subtitle:'met Strouven Sanne • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1772569,naam:'Mens Silas',initialen:'SM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1508203,naam:'Meulders Kars',initialen:'KM',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:171521,naam:'Meulders Patrick',initialen:'PM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1751390,naam:'Meulemans Jean-Michel',initialen:'JM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1108735,naam:'Meulemans Stan',initialen:'SM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:869232,naam:'Meuris Julie',initialen:'JM',geslacht:'V',ranking:100,verwachtRanking:100,wins:2,losses:4,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Van der Veken Maren • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Van der Veken Maren • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:511626,naam:'Michaux Lucas',initialen:'LM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1857214,naam:'Mommens Olivier',initialen:'OM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:195108,naam:'Moons Corneel',initialen:'CM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:208962,naam:'Moons Dirk',initialen:'DM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:962143,naam:'Moons Jaak',initialen:'JM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:268029,naam:'Moons Victor',initialen:'VM',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1583075,naam:'Mortier Eva',initialen:'EM',geslacht:'V',ranking:100,verwachtRanking:200,wins:17,losses:12,toernooien:[TournamentResult(title:'SPORTPASSIE',series:'PD1
',subtitle:'met Raedemaekers Lisa • finale • 22 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PG2
',subtitle:'met Peeters Stijn • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Raedemaekers Lisa • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Florence Fugere • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Cleuren Nele • 1/2 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Van Leemputten Shana • poule • 8 feb 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1573738,naam:'Naeye Ann',initialen:'AN',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:1703488,naam:'Nijs Kris',initialen:'KN',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1787665,naam:'Nolmans Wilfried',initialen:'WN',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1511658,naam:'Nuyts Maxim',initialen:'MN',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1511692,naam:'Nuyts Thibo',initialen:'TN',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:775217,naam:'Nys Els',initialen:'EN',geslacht:'V',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Baute Linda • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1036960,naam:'Oosterbaan Maarten',initialen:'MO',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1685994,naam:'Oosterbaan Niel',initialen:'NO',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:882464,naam:'Oosterbaan Vik',initialen:'VO',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:952310,naam:'Oosters Arthur',initialen:'AO',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:886944,naam:'Oosters Emile',initialen:'EO',geslacht:'M',ranking:100,verwachtRanking:200,wins:8,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Beyens Maria Alejandra • finale • 15 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Beyens Maria Alejandra • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false)]),
  SpelerDetail(id:1933586,naam:'Paessens Michael',initialen:'MP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1581555,naam:'Peeters Ronald',initialen:'RP',geslacht:'M',ranking:100,verwachtRanking:100,wins:3,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Peeters Karel • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1763103,naam:'Pekoz Adil',initialen:'AP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1763101,naam:'Pekoz Omer',initialen:'OP',geslacht:'M',ranking:100,verwachtRanking:200,wins:7,losses:5,toernooien:[TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Isayev Milen • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Pekoz Aysegul • 1/2 finale • 15 feb 2026',wins:4,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Pekoz Aysegul • 1/4 finale • 8 feb 2026',wins:1,losses:3,isInterclub:false)]),
  SpelerDetail(id:478142,naam:'Piot Hans',initialen:'HP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:180143,naam:'Piot Jonas',initialen:'JP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:666215,naam:'Piot Wout',initialen:'WP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1859833,naam:'Pollaris Sven',initialen:'SP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1728314,naam:'Portauwe Alexander',initialen:'AP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1652076,naam:'Portauwe Glen',initialen:'GP',geslacht:'M',ranking:100,verwachtRanking:100,wins:5,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanderveken Yoni • poule • 28 dec 2025',wins:2,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Vanderveken Yoni • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1860577,naam:'Postelmans Stan',initialen:'SP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1710214,naam:'Praet Stan',initialen:'SP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1904791,naam:'Proost Sam',initialen:'SP',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1764249,naam:'Raedemaekers Cisse',initialen:'CR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1794820,naam:'Raedemaekers Lisa',initialen:'LR',geslacht:'V',ranking:100,verwachtRanking:200,wins:32,losses:30,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'SPORTPASSIE',series:'PD1
',subtitle:'met Mortier Eva • finale • 22 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Esma Mutlu • finale • 8 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Mortier Eva • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. WINTERSLAG',series:'PD1
',subtitle:'met Vuerinckx Diane • finale • 15 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vuerinckx Diane • 1/4 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Wierinckx Kevin • 1/4 finale • 15 mrt 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Raedemaekers Peter • 1/4 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD1
',subtitle:'met Vuerinckx Diane • 1/4 finale • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'K. TONGERSE T.C.',series:'PD1
',subtitle:'met Shigehara Akiko • 1/4 finale • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Mantellina Carlo • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PG2
',subtitle:'met Wierinckx Kevin • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Shigehara Akiko • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PG1
',subtitle:'met Mantellina Carlo • poule • 15 feb 2026',wins:0,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Wierinckx Kevin • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1759873,naam:'Raedemaekers Peter',initialen:'PR',geslacht:'M',ranking:100,verwachtRanking:100,wins:4,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Raedemaekers Lisa • 1/4 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1764243,naam:'Raedemaekers Robbe',initialen:'RR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1764248,naam:'Raedemaekers Seppe',initialen:'SR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:325028,naam:'Raymaekers Jo',initialen:'JR',geslacht:'M',ranking:100,verwachtRanking:100,wins:3,losses:4,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Van Lommel Maxim • 1/8 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Cuypers Vincent • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1816969,naam:'Rector Herbert',initialen:'HR',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:397387,naam:'Reniers Jordy',initialen:'JR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Seldeslagh Martine • poule • 28 dec 2025',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Torfs Elias • poule • 18 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanderstraeten Rohnny • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:234320,naam:'Reweghs Arne',initialen:'AR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:148474,naam:'Reweghs Robbe',initialen:'RR',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1818432,naam:'Roekaerts Mil',initialen:'MR',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1801053,naam:'Romi De Wit',initialen:'WR',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:1460300,naam:'Roosen Annelies',initialen:'AR',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1026520,naam:'Sazlik Cem',initialen:'CS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1945296,naam:'Scevenels Troy',initialen:'TS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1957850,naam:'Scheepmans Nick',initialen:'NS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1464207,naam:'Schonewille Sebastiaan',initialen:'SS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1729712,naam:'Schotsmans Louis',initialen:'LS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1704881,naam:'Schuermans Dries',initialen:'DS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1639338,naam:'Schutters Benny',initialen:'BS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1576811,naam:'Shigehara Akiko',initialen:'AS',geslacht:'V',ranking:100,verwachtRanking:100,wins:8,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD1
',subtitle:'met Gruszkow Jardena • 1/2 finale • 18 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'K. TONGERSE T.C.',series:'PD1
',subtitle:'met Raedemaekers Lisa • 1/4 finale • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PD1
',subtitle:'met Vuerinckx Diane • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Raedemaekers Lisa • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1730819,naam:'Smets Milo',initialen:'MS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1717967,naam:'Speetjens Bram',initialen:'BS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1717968,naam:'Speetjens Simon',initialen:'SS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1467606,naam:'Spruyt Ferre',initialen:'FS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1248592,naam:'Stalmans Sandy',initialen:'SS',geslacht:'V',ranking:100,verwachtRanking:200,wins:12,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Mol Tennis en Padel Club',series:'PD1
',subtitle:'met Verbist Amber • finale • 8 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD1
',subtitle:'met Verbist Amber • 1/2 finale • 1 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Vergoosen Cindy • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Vergoosen Cindy • 1/4 finale • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. HALEN DE ZWALUW',series:'PD2
',subtitle:'met Maes Patricia • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1926847,naam:'Steegmans Antony',initialen:'AS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629886,naam:'Stevens Bart',initialen:'BS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1787547,naam:'Stienlet Seth',initialen:'SS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:6,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Beyens Noah • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Vanderghote Mathias • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1721668,naam:'Stiers Wannes',initialen:'WS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1926143,naam:'Stillaert Johan',initialen:'JS',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1573687,naam:'Tack Guy',initialen:'GT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1739928,naam:'Terweduwe Tobias',initialen:'TT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1868467,naam:'Thiels Arthur',initialen:'AT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:879515,naam:'Thiry Jonas',initialen:'JT',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:446866,naam:'Thiry Joël',initialen:'JT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1574674,naam:'Thomeer Cobe',initialen:'CT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1936442,naam:'Thys Dirk',initialen:'DT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1851213,naam:'Tielens Marc',initialen:'MT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1824924,naam:'Toetenel Steve',initialen:'ST',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/5 matchen gewonnen',wins:1,losses:4,isInterclub:true)]),
  SpelerDetail(id:225805,naam:'Tom Baecke',initialen:'BT',geslacht:'M',ranking:100,verwachtRanking:100,wins:4,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true)]),
  SpelerDetail(id:717717,naam:'Torfs Indra',initialen:'IT',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1707192,naam:'Tossyn Daniël',initialen:'DT',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:252247,naam:'Triest Sarah',initialen:'ST',geslacht:'V',ranking:100,verwachtRanking:200,wins:7,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Melissa De Sousa • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PD1
',subtitle:'met Melissa De Sousa • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1585168,naam:'Urlings Ralph',initialen:'RU',geslacht:'M',ranking:100,verwachtRanking:200,wins:21,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van den Bosch Maarten • finale • 4 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Van den Bosch Maarten • finale • 25 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Loon Wim • finale • 1 mrt 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Smout Liesbet • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Smout Liesbet • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1875728,naam:'Valgaeren Tuur',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629884,naam:'Van Aerde Steven',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:3,losses:2,toernooien:[TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Vijgen Riet • 1/2 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:1821559,naam:'Van Aerschot Davy',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:1705830,naam:'Van Aerschot Katrien',initialen:'KV',geslacht:'V',ranking:100,verwachtRanking:100,wins:6,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Michiel Bosmans • 1/2 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Hennebel Stefanie • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1565636,naam:'Van Avondt Jurgen',initialen:'JV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1754425,naam:'Van Avondt Steven',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1825983,naam:'Van Campenhout Steven',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:927149,naam:'Van Craeyevelt Philip',initialen:'PV',geslacht:'M',ranking:100,verwachtRanking:200,wins:12,losses:5,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Vandenreyken Evi • finale • 25 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Vandenreyken Evi • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PG1
',subtitle:'met Goossens Sandra • 1/2 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Loon Wim • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1387203,naam:'Van Der Gucht Ruben',initialen:'RV',geslacht:'M',ranking:100,verwachtRanking:100,wins:3,losses:1,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Jarne Wittemans • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false)]),
  SpelerDetail(id:1868712,naam:'Van Hemelen Lasse',initialen:'LV',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:483115,naam:'Van Holle Patrick',initialen:'PV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1680600,naam:'Van Inthoudt Geert',initialen:'GV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1659119,naam:'Van Kerkhoven Wim',initialen:'WV',geslacht:'M',ranking:100,verwachtRanking:200,wins:8,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/1 matchen gewonnen',wins:1,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Frooninckx Boris • 1/2 finale • 1 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Frooninckx Boris • 1/2 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Frooninckx Boris • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1371946,naam:'Van Laer Joran',initialen:'JV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725718,naam:'Van Leemputten Filip',initialen:'FV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611035,naam:'Van Linthoudt Kris',initialen:'KV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725399,naam:'Van Loon Flor',initialen:'FV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1713943,naam:'Van Loon Wannes',initialen:'WV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1725393,naam:'Van Loon Wim',initialen:'WV',geslacht:'M',ranking:100,verwachtRanking:200,wins:7,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Urlings Ralph • finale • 1 mrt 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Van Craeyevelt Philip • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1816549,naam:'Van Meerbeeck Bert',initialen:'BV',geslacht:'M',ranking:100,verwachtRanking:100,wins:3,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Van Meerbeeck Toby • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1836914,naam:'Van Meerbeeck Robbe',initialen:'RV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1839653,naam:'Van Meerbeeck Toby',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Van Meerbeeck Bert • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1934895,naam:'Van Meerbeeck Tristan',initialen:'TV',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1621733,naam:'Van Melckebeke Bart',initialen:'BV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1729711,naam:'Van Ransbeek Mathis',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1639663,naam:'Van Rensbergen Bram',initialen:'BV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1604920,naam:'Van Rompaey Brenda',initialen:'BV',geslacht:'V',ranking:100,verwachtRanking:100,wins:5,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/3 matchen gewonnen',wins:3,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Verreth Patrick • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vandenreyken Evi • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:940541,naam:'Van Weddingen Samuel',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:348880,naam:'Van den Bosch Maarten',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:200,wins:13,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Urlings Ralph • finale • 4 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Urlings Ralph • finale • 25 jan 2026',wins:5,losses:1,isInterclub:false)]),
  SpelerDetail(id:1633331,naam:'Van den Eynde Dries',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:441308,naam:'Van den dries Siemon',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true)]),
  SpelerDetail(id:1571448,naam:'Van der Veken Herbert',initialen:'HV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1460028,naam:'Van der Veken Jamin',initialen:'JV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:672694,naam:'Van der Veken Maren',initialen:'MV',geslacht:'V',ranking:100,verwachtRanking:100,wins:2,losses:6,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Meuris Julie • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Meuris Julie • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD2
',subtitle:'met Van Leemputten Shana • poule • 15 mrt 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1823453,naam:'Van der borght Dieter',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1763951,naam:'Van ouytsel Kristof',initialen:'KV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1818404,naam:'Vanbellingen Tristan',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1710432,naam:'Vandenbroeck Jimmy',initialen:'JV',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:4,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Matti Monival • 1/8 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Matti Monival • poule • 18 jan 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1614635,naam:'Vandenreyken Evi',initialen:'EV',geslacht:'V',ranking:100,verwachtRanking:200,wins:24,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'T.C. WINTERSLAG',series:'PD1
',subtitle:'met Vanstraelen Karen • finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Van Craeyevelt Philip • finale • 25 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Van Craeyevelt Philip • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Wouters Inge • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Wouters Inge • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Wouters Inge • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Vannijvel Vanessa • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Van Rompaey Brenda • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1852242,naam:'Vandeput Sebastian',initialen:'SV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1709807,naam:'Vander Elst Tuur',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1709808,naam:'Vander Elst Witse',initialen:'WV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1435580,naam:'Vanderelst Robin',initialen:'RV',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true)]),
  SpelerDetail(id:1942253,naam:'Vandereycken Dex',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1704804,naam:'Vanderghote Mathias',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Stienlet Seth • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1490109,naam:'Vanderveken Yoni',initialen:'YV',geslacht:'M',ranking:100,verwachtRanking:100,wins:9,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Eykens Kris • 1/8 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Portauwe Glen • poule • 28 dec 2025',wins:2,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Eykens Kris • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Portauwe Glen • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:2002850,naam:'Vandeweege Céderic',initialen:'CV',geslacht:'M',ranking:100,verwachtRanking:100,wins:8,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Verschaeren Niels • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Verschaeren Niels • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG1
',subtitle:'met Jacquemyn Chabeli • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH1
',subtitle:'met Wolf Tobback • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1611809,naam:'Vangossum David',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:827760,naam:'Vanhamme Arnaud',initialen:'AV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1824570,naam:'Vanhellemont David',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1612738,naam:'Vanhemelen Tuur',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:200,wins:35,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Dillen Storm • finale • 11 jan 2026',wins:7,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Dillen Storm • finale • 8 mrt 2026',wins:6,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Beynaerts Niel • finale • 25 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Beynaerts Niel • finale • 4 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Dillen Storm • finale • 15 feb 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'T.C. WIMBLEDON',series:'PH1
',subtitle:'met Goyens Miel • 1/2 finale • 22 feb 2026',wins:4,losses:1,isInterclub:false)]),
  SpelerDetail(id:264386,naam:'Vanheusden Pieter',initialen:'PV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1414733,naam:'Vanhoegaerden Maya',initialen:'MV',geslacht:'V',ranking:100,verwachtRanking:100,wins:3,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/5 matchen gewonnen',wins:1,losses:4,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Fonteyn Elina • 1/4 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Patronelli Silvia • poule • 18 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:2004681,naam:'Vaningh Ronny',initialen:'RV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:891470,naam:'Vanloot Miel',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1810569,naam:'Vanluyten Nils',initialen:'NV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1868663,naam:'Vanmeensel Vic',initialen:'VV',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1623929,naam:'Vanstraelen Karen',initialen:'KV',geslacht:'V',ranking:100,verwachtRanking:200,wins:8,losses:9,toernooien:[TournamentResult(title:'T.C. WINTERSLAG',series:'PD1
',subtitle:'met Vandenreyken Evi • finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Vannijvel Vanessa • 1/4 finale • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Florence Fugere • 1/2 finale • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Florence Fugere • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Vannijvel Vanessa • 1/4 finale • 8 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:363303,naam:'Velle Tom',initialen:'TV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1860601,naam:'Ven Kasper',initialen:'KV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:402509,naam:'Ven Kristof',initialen:'KV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1753272,naam:'Ver Berne Marc',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:238968,naam:'Verbist Amber',initialen:'AV',geslacht:'V',ranking:100,verwachtRanking:200,wins:9,losses:5,toernooien:[TournamentResult(title:'Mol Tennis en Padel Club',series:'PD1
',subtitle:'met Stalmans Sandy • finale • 8 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD1
',subtitle:'met Stalmans Sandy • 1/2 finale • 1 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Garmyn Rebecca • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1486545,naam:'Verdeyen Elke',initialen:'EV',geslacht:'V',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1818648,naam:'Verellen Jacob',initialen:'JV',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1571439,naam:'Verhaegen Danny',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:1460027,naam:'Verhaegen Krista',initialen:'KV',geslacht:'V',ranking:100,verwachtRanking:100,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:909577,naam:'Vernaillen Mathias',initialen:'MV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1624176,naam:'Verreth Patrick',initialen:'PV',geslacht:'M',ranking:100,verwachtRanking:100,wins:1,losses:2,toernooien:[TournamentResult(title:'SOLTO',series:'PG1
',subtitle:'met Van Rompaey Brenda • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1774951,naam:'Veys Roel',initialen:'RV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1809044,naam:'Vinagre Diego',initialen:'DV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1873713,naam:'Vleminckx Storm',initialen:'SV',geslacht:'U',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1873712,naam:'Vleminckx Wolf',initialen:'WV',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1727363,naam:'Vuerinckx Diane',initialen:'DV',geslacht:'V',ranking:100,verwachtRanking:100,wins:12,losses:22,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'T.C. WINTERSLAG',series:'PD1
',subtitle:'met Raedemaekers Lisa • finale • 15 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Raedemaekers Lisa • 1/4 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD1
',subtitle:'met Raedemaekers Lisa • 1/4 finale • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PD1
',subtitle:'met Shigehara Akiko • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD1
',subtitle:'met Salaets Nele • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Maes Karine • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Mortier Eva • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Raedemaekers Lisa • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Raedemaekers Lisa • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. HEIVELD',series:'PD1
',subtitle:'met Salaets Nele • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1611931,naam:'Wauters Bert',initialen:'BW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1585476,naam:'Weets Enias',initialen:'EW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:994879,naam:'Weverbergh Otis',initialen:'OW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1866883,naam:'Willems Liam',initialen:'LW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1787035,naam:'Willems Ruben',initialen:'RW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1569142,naam:'Willems Tom',initialen:'TW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1621471,naam:'Willems Wouter',initialen:'WW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1700184,naam:'Wolfs Dominique',initialen:'DW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1780444,naam:'Wollants Arthur',initialen:'AW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1627267,naam:'Wouters Felix',initialen:'FW',geslacht:'M',ranking:100,verwachtRanking:100,wins:2,losses:5,toernooien:[TournamentResult(title:'SOLTO',series:'PH1
',subtitle:'met Dillen Storm • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH1
',subtitle:'met Goyens Miel • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1465050,naam:'Wouters Inge',initialen:'IW',geslacht:'V',ranking:100,verwachtRanking:100,wins:8,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD1
',subtitle:'met Vandenreyken Evi • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD1
',subtitle:'met Vandenreyken Evi • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD1
',subtitle:'met Vandenreyken Evi • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD1
',subtitle:'met Maes Karine • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG1
',subtitle:'met Daenen Kim • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1708001,naam:'Wouters Kevin',initialen:'KW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1819663,naam:'Wuestenberg Patrick',initialen:'PW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:7636,naam:'Wuyts Jens',initialen:'JW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:196207,naam:'Wuyts Luka',initialen:'LW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:863067,naam:'Wuyts Sammy',initialen:'SW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:285626,naam:'Wynants Gunther',initialen:'GW',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1629986,naam:'YGeyskens YJan',initialen:'YY',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1778530,naam:'Zandecki Cas',initialen:'CZ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1955895,naam:'Zeboudj Lounes',initialen:'LZ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:871607,naam:'Zvar Adriaan',initialen:'AZ',geslacht:'M',ranking:100,verwachtRanking:100,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1617384,naam:'Adriaensen Hendrik',initialen:'HA',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:646909,naam:'Adriaensen Joris',initialen:'JA',geslacht:'M',ranking:200,verwachtRanking:300,wins:12,losses:16,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Garmyn Rebecca • finale • 15 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Crotteux Katlijn • 1/2 finale • 25 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Weets Peter • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH3
',subtitle:'met De Clerck Koen • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met De Clerck Koen • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Claes Inge • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met De Clerck Koen • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1649612,naam:'Alaerts Neal',initialen:'NA',geslacht:'M',ranking:200,verwachtRanking:300,wins:16,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Triantafillidis Zacharias • 1/2 finale • 1 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Verstraeten Ben • 1/2 finale • 15 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Hye Anaïs • finale • 15 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Weets Peter • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Claes Inge • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1513206,naam:'Aslan Metin',initialen:'MA',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1691845,naam:'Beaufays Freddy',initialen:'FB',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:680055,naam:'Caen Ellen',initialen:'EC',geslacht:'V',ranking:200,verwachtRanking:300,wins:8,losses:5,toernooien:[TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Van Gelder Sary • finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Van Gelder Sary • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Claes Niels • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1617070,naam:'Caers Sam',initialen:'SC',geslacht:'M',ranking:200,verwachtRanking:100,wins:0,losses:6,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Dejaeger Cecile • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Alaerts Jill • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1462351,naam:'Ceusters Jasper',initialen:'JC',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1838013,naam:'Claes Bjorn',initialen:'BC',geslacht:'M',ranking:200,verwachtRanking:300,wins:19,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Claes Niels • finale • 25 jan 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Claes Niels • finale • 15 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Claes Niels • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Claes Niels • 1/2 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Jeroen Fortan • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Cortoos Nico • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Claes Niels • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:6554,naam:'Claes Inge',initialen:'IC',geslacht:'V',ranking:200,verwachtRanking:100,wins:7,losses:19,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'T.C. HALEN DE ZWALUW',series:'PD2
',subtitle:'met Garmyn Rebecca • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Weets Peter • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Adriaensen Joris • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD2
',subtitle:'met Garmyn Rebecca • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Mahy Marijke • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Alaerts Neal • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Verstraeten Ben • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1625280,naam:'Claes Niels',initialen:'NC',geslacht:'M',ranking:200,verwachtRanking:300,wins:23,losses:20,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/7 matchen gewonnen',wins:4,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Claes Bjorn • finale • 25 jan 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Claes Bjorn • finale • 15 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Claes Bjorn • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Meynckens Gerry • 1/2 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Claes Bjorn • 1/2 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH3
',subtitle:'met Desaever Joachim • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Caen Ellen • 1/4 finale • 25 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Desaever Joachim • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Claes Bjorn • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:401920,naam:'Coeck Sofie',initialen:'SC',geslacht:'V',ranking:200,verwachtRanking:100,wins:1,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'T.C. SMASH KERMT',series:'PD2
',subtitle:'met Maes Patricia • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Maes Patricia • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1699326,naam:'Cornelissen Patricia',initialen:'PC',geslacht:'V',ranking:200,verwachtRanking:200,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Sente Carine • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1811128,naam:'Cortoos Nico',initialen:'NC',geslacht:'M',ranking:200,verwachtRanking:200,wins:8,losses:9,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Jeroen Fortan • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Daenen Ann • 1/2 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met David Gelade • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met David Gelade • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Claes Bjorn • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1568267,naam:'Craninckx Geert',initialen:'GC',geslacht:'M',ranking:200,verwachtRanking:200,wins:4,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true)]),
  SpelerDetail(id:1580631,naam:'Crotteux Katlijn',initialen:'KC',geslacht:'V',ranking:200,verwachtRanking:200,wins:7,losses:10,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Adriaensen Joris • 1/2 finale • 25 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Govaerts Nathalie • 1/4 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Serre Sharina • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Weets Peter • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met De Clerck Koen • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1807852,naam:'Daenen Ann',initialen:'AD',geslacht:'V',ranking:200,verwachtRanking:300,wins:10,losses:5,toernooien:[TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Sente Carine • finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Cortoos Nico • 1/2 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Van Aerschot Hans • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Van Aerschot Hans • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:1641673,naam:'De Block Dries',initialen:'DD',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1627144,naam:'De Roover Koen',initialen:'KD',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:2,toernooien:[TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Deliever Danny • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1624359,naam:'Deckx Inge',initialen:'ID',geslacht:'V',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1406283,naam:'Dejaeger Cecile',initialen:'CD',geslacht:'V',ranking:200,verwachtRanking:100,wins:1,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'T.C. SMASH KERMT',series:'PD2
',subtitle:'met Alaerts Jill • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Caers Sam • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Alaerts Jill • poule • 15 mrt 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1735039,naam:'Delestinne Thomas',initialen:'TD',geslacht:'M',ranking:200,verwachtRanking:300,wins:21,losses:4,toernooien:[TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Triantafillidis Zacharias • finale • 8 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Triantafillidis Zacharias • finale • 15 mrt 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PH2
',subtitle:'met Triantafillidis Zacharias • 1/2 finale • 4 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Jeroen Fortan • 1/2 finale • 28 dec 2025',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Garrincha Diegem',series:'PH2
',subtitle:'met Triantafillidis Zacharias • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:608277,naam:'Deliever Danny',initialen:'DD',geslacht:'M',ranking:200,verwachtRanking:300,wins:10,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Alaerts Marischa • 1/2 finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Alaerts Marischa • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met De Roover Koen • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1811122,naam:'Dox Rebecca',initialen:'RD',geslacht:'V',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1396837,naam:'Evrard Alexandre',initialen:'AE',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Hof Thomas • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1682503,naam:'Evrard Pierre',initialen:'PE',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true)]),
  SpelerDetail(id:1749802,naam:'Feyaerts Lars',initialen:'LF',geslacht:'M',ranking:200,verwachtRanking:200,wins:3,losses:1,toernooien:[TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Slegers Steve • 1/4 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false)]),
  SpelerDetail(id:1625933,naam:'Foulon Michiel',initialen:'MF',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:797884,naam:'Foulon Wouter',initialen:'WF',geslacht:'M',ranking:200,verwachtRanking:200,wins:4,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true)]),
  SpelerDetail(id:1524956,naam:'Garcia Kevin',initialen:'KG',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1709277,naam:'Garmyn Rebecca',initialen:'RG',geslacht:'V',ranking:200,verwachtRanking:200,wins:13,losses:16,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Adriaensen Joris • finale • 15 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'T.C. HALEN DE ZWALUW',series:'PD2
',subtitle:'met Claes Inge • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Verbist Amber • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD2
',subtitle:'met Claes Inge • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met De Clerck Koen • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Van Leemputten Shana • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1448571,naam:'Gilles Geerkens',initialen:'GG',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611707,naam:'Goyens Simon',initialen:'SG',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Van Hoovels Gert • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1429169,naam:'Guilmot Léa',initialen:'LG',geslacht:'V',ranking:200,verwachtRanking:200,wins:8,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/5 matchen gewonnen',wins:1,losses:4,isInterclub:true),TournamentResult(title:'T.C. DE CHALET',series:'PD2
',subtitle:'met Hye Anaïs • finale • 1 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Hye Anaïs • 1/2 finale • 8 feb 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Hye Anaïs • 1/4 finale • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Alaerts Jill • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1580701,naam:'Guisson Ine',initialen:'IG',geslacht:'V',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1614771,naam:'Hendrickx Robin',initialen:'RH',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1705582,naam:'Herben Aurélie',initialen:'AH',geslacht:'V',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:250850,naam:'Hof Dennis',initialen:'DH',geslacht:'M',ranking:200,verwachtRanking:200,wins:3,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/6 matchen gewonnen',wins:2,losses:4,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Hof Thomas • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1707301,naam:'Hof Thomas',initialen:'TH',geslacht:'M',ranking:200,verwachtRanking:200,wins:9,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/6 matchen gewonnen',wins:3,losses:3,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Michiels Joachim • finale • 15 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Hof Dennis • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Evrard Alexandre • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1711370,naam:'Hye Anaïs',initialen:'AH',geslacht:'V',ranking:200,verwachtRanking:300,wins:18,losses:14,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Alaerts Neal • finale • 15 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. DE CHALET',series:'PD2
',subtitle:'met Guilmot Léa • finale • 1 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PD2
',subtitle:'met Alaerts Jill • 1/2 finale • 11 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Guilmot Léa • 1/2 finale • 8 feb 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Guilmot Léa • 1/4 finale • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Alaerts Jill • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PD3
',subtitle:'met Van Vlasselaer Melissa • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1588662,naam:'Janssens Britt',initialen:'BJ',geslacht:'V',ranking:200,verwachtRanking:200,wins:8,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Mahy Marijke • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Mahy Marijke • 1/2 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Mahy Marijke • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Mahy Marijke • poule • 8 feb 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1418394,naam:'Jeroen Fortan',initialen:'FJ',geslacht:'M',ranking:200,verwachtRanking:300,wins:19,losses:13,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Cortoos Nico • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Delestinne Thomas • 1/2 finale • 28 dec 2025',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Slegers Steve • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'KTPC De Mangel',series:'PG2
',subtitle:'met Laureys Elke • 1/2 finale • 15 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PG2
',subtitle:'met Dumon Carolien • 1/2 finale • 25 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Claes Bjorn • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Vermeir Pascal • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Vanthienen Wendy • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:304918,naam:'Jochmans Thomas',initialen:'TJ',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1795006,naam:'Jonas Naert',initialen:'NJ',geslacht:'M',ranking:200,verwachtRanking:200,wins:3,losses:1,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Schroyens Ben • 1/4 finale • 15 feb 2026',wins:3,losses:1,isInterclub:false)]),
  SpelerDetail(id:1697933,naam:'Kottas Rudy',initialen:'RK',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:5,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PH2
',subtitle:'met Kottas Mathieu • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Leclercq Cathy • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:186833,naam:'Laureys Elke',initialen:'EL',geslacht:'V',ranking:200,verwachtRanking:200,wins:6,losses:9,toernooien:[TournamentResult(title:'KTPC De Mangel',series:'PG2
',subtitle:'met Jeroen Fortan • 1/2 finale • 15 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met van der Motte Annelies • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Sente Carine • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'KON. EXCELSIOR T.C. HASSELT',series:'PD2
',subtitle:'met van der Motte Annelies • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1567889,naam:'Leys Bart',initialen:'BL',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:1577603,naam:'Maes Patricia',initialen:'PM',geslacht:'V',ranking:200,verwachtRanking:100,wins:3,losses:14,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'T.C. BASVELD',series:'PG2
',subtitle:'met Reynaerts Robby • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. SMASH KERMT',series:'PD2
',subtitle:'met Coeck Sofie • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. HALEN DE ZWALUW',series:'PD2
',subtitle:'met Stalmans Sandy • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PD2
',subtitle:'met Van Aerschot Nathalie • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Coeck Sofie • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1683819,naam:'Mahy Marijke',initialen:'MM',geslacht:'V',ranking:200,verwachtRanking:200,wins:8,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Janssens Britt • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Janssens Britt • 1/2 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Janssens Britt • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Janssens Britt • poule • 8 feb 2026',wins:0,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Claes Inge • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1622467,naam:'Meynckens Gerry',initialen:'GM',geslacht:'M',ranking:200,verwachtRanking:300,wins:12,losses:6,toernooien:[TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Van Hoovels Gert • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Van Hoovels Gert • finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Van Hoovels Gert • 1/2 finale • 15 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Claes Niels • 1/2 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1774238,naam:'Michiels Joachim',initialen:'JM',geslacht:'M',ranking:200,verwachtRanking:300,wins:9,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Hof Thomas • finale • 15 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Ponsaerts Dien • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1729717,naam:'Nulens Koen',initialen:'KN',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true)]),
  SpelerDetail(id:1583078,naam:'Peeters Karel',initialen:'KP',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Peeters Ronald • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:882453,naam:'Peeters Stijn',initialen:'SP',geslacht:'M',ranking:200,verwachtRanking:200,wins:7,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PG2
',subtitle:'met Mortier Eva • finale • 4 jan 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:1774995,naam:'Ponsaerts Dien',initialen:'DP',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Michiels Joachim • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:639394,naam:'Reynaerts Robby',initialen:'RR',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Van Eycken Frank • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. BASVELD',series:'PG2
',subtitle:'met Maes Patricia • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1648759,naam:'Schollaert Alan',initialen:'AS',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:769785,naam:'Sente Carine',initialen:'CS',geslacht:'V',ranking:200,verwachtRanking:200,wins:10,losses:19,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Daenen Ann • finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Torfs Elias • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Mol Tennis en Padel Club',series:'PG2
',subtitle:'met Torfs Elias • 1/4 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Cornelissen Patricia • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Laureys Elke • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Torfs Elias • poule • 18 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Torfs Marc • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Torfs Elias • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:167564,naam:'Serre Sharina',initialen:'SS',geslacht:'V',ranking:200,verwachtRanking:200,wins:1,losses:5,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Crotteux Katlijn • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Renier Evelien • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:873335,naam:'Slegers Steve',initialen:'SS',geslacht:'M',ranking:200,verwachtRanking:300,wins:11,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Vermeir Pascal • 1/2 finale • 15 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Feyaerts Lars • 1/4 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Jeroen Fortan • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Vermeir Pascal • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1684416,naam:'Thielens Roel',initialen:'RT',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:375731,naam:'Torfs Elias',initialen:'ET',geslacht:'M',ranking:200,verwachtRanking:200,wins:6,losses:15,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Sente Carine • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Mol Tennis en Padel Club',series:'PG2
',subtitle:'met Sente Carine • 1/4 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Sente Carine • poule • 18 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Reniers Jordy • poule • 18 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Sente Carine • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:702726,naam:'Triantafillidis Zacharias',initialen:'ZT',geslacht:'M',ranking:200,verwachtRanking:300,wins:37,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH2
',subtitle:'met Delestinne Thomas • finale • 15 mrt 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Delestinne Thomas • finale • 8 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Deraemaecker David • finale • 1 mrt 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'HERENTALSE',series:'PH3
',subtitle:'met Macquoy Ruben • finale • 8 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PH2
',subtitle:'met Delestinne Thomas • 1/2 finale • 4 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH2
',subtitle:'met Alaerts Neal • 1/2 finale • 1 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Masala Lori • 1/4 finale • 15 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Garrincha Diegem',series:'PH2
',subtitle:'met Delestinne Thomas • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1809637,naam:'Van Aerschot Hans',initialen:'HV',geslacht:'M',ranking:200,verwachtRanking:200,wins:4,losses:3,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Daenen Ann • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Daenen Ann • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:906141,naam:'Van Aerschot Nathalie',initialen:'NV',geslacht:'V',ranking:200,verwachtRanking:100,wins:1,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lille',series:'PD2
',subtitle:'met Maes Patricia • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1613740,naam:'Van Hoovels Gert',initialen:'GV',geslacht:'M',ranking:200,verwachtRanking:300,wins:11,losses:6,toernooien:[TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Meynckens Gerry • 1/2 finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Meynckens Gerry • finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH2
',subtitle:'met Meynckens Gerry • 1/2 finale • 15 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PH2
',subtitle:'met Goyens Simon • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:406160,naam:'Van Leemputten Shana',initialen:'SV',geslacht:'V',ranking:200,verwachtRanking:100,wins:2,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Mortier Eva • poule • 8 feb 2026',wins:0,losses:2,isInterclub:false),TournamentResult(title:'T.C. ZELEM',series:'PD2
',subtitle:'met Van der Veken Maren • poule • 15 mrt 2026',wins:0,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Garmyn Rebecca • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1644368,naam:'Van den dries Jan',initialen:'JV',geslacht:'M',ranking:200,verwachtRanking:200,wins:5,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'5/6 matchen gewonnen',wins:5,losses:1,isInterclub:true)]),
  SpelerDetail(id:1514807,naam:'Van den dries Sander',initialen:'SV',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:774473,naam:'Van uytsel Gitte',initialen:'GV',geslacht:'V',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1579434,naam:'Vancauwenbergh Nico',initialen:'NV',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:76967,naam:'Vandeput Joris',initialen:'JV',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1433937,naam:'Vander Weyden Wim',initialen:'WV',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:3,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Patronelli Silvia • poule • 28 dec 2025',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1614999,naam:'Vannijvel Vanessa',initialen:'VV',geslacht:'V',ranking:200,verwachtRanking:200,wins:5,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Vanstraelen Karen • 1/4 finale • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Vandenreyken Evi • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD2
',subtitle:'met Vanstraelen Karen • 1/4 finale • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD2
',subtitle:'met Maes Linda • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1697052,naam:'Vanthienen Wendy',initialen:'WV',geslacht:'V',ranking:200,verwachtRanking:200,wins:5,losses:6,toernooien:[TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PG2
',subtitle:'met Vermeir Pascal • 1/4 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Jeroen Fortan • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Vermeir Pascal • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1248591,naam:'Vergoosen Cindy',initialen:'CV',geslacht:'V',ranking:200,verwachtRanking:200,wins:5,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PD2
',subtitle:'met Stalmans Sandy • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Stalmans Sandy • 1/4 finale • 8 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1511293,naam:'Verhaeren Arne',initialen:'AV',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:544909,naam:'Vermeir Pascal',initialen:'PV',geslacht:'M',ranking:200,verwachtRanking:200,wins:11,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Slegers Steve • 1/2 finale • 15 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Slegers Steve • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Jeroen Fortan • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PG2
',subtitle:'met Vanthienen Wendy • 1/4 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Vanthienen Wendy • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1139272,naam:'Verryt Dries',initialen:'DV',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:1743957,naam:'Ward Spenders',initialen:'SW',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1408656,naam:'Weets Peter',initialen:'PW',geslacht:'M',ranking:200,verwachtRanking:200,wins:5,losses:8,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Alaerts Neal • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Adriaensen Joris • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Claes Inge • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Crotteux Katlijn • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1822166,naam:'Wierinckx Kevin',initialen:'KW',geslacht:'M',ranking:200,verwachtRanking:200,wins:8,losses:15,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG2
',subtitle:'met Goossens Sandra • 1/4 finale • 8 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Raedemaekers Lisa • 1/4 finale • 15 mrt 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PG2
',subtitle:'met Raedemaekers Lisa • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG2
',subtitle:'met Gruszkow Deborah • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Van Vlierberghe Kristof • poule • 28 dec 2025',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Raedemaekers Lisa • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1603241,naam:'Wijnants Pieter',initialen:'PW',geslacht:'M',ranking:200,verwachtRanking:200,wins:2,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true)]),
  SpelerDetail(id:1809131,naam:'Wijns Dennis',initialen:'DW',geslacht:'M',ranking:200,verwachtRanking:300,wins:9,losses:5,toernooien:[TournamentResult(title:'SOLTO',series:'PH2
',subtitle:'met Jelle Alaerts • finale • 8 feb 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH2
',subtitle:'met Jelle Alaerts • 1/4 finale • 1 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG2
',subtitle:'met Van Gelder Sary • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1683862,naam:'Winnelinckx Maarten',initialen:'MW',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1608046,naam:'Wouters Jonatan',initialen:'JW',geslacht:'M',ranking:200,verwachtRanking:200,wins:1,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/5 matchen gewonnen',wins:1,losses:4,isInterclub:true)]),
  SpelerDetail(id:1627355,naam:'Yannick Arnoets',initialen:'AY',geslacht:'M',ranking:200,verwachtRanking:200,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1640313,naam:'van der Motte Annelies',initialen:'AV',geslacht:'V',ranking:200,verwachtRanking:200,wins:7,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Glorieux Jelsa • 1/2 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PD2
',subtitle:'met Laureys Elke • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'VIVA PADEL BERLAAR',series:'PD2
',subtitle:'met Glorieux Jelsa • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'KON. EXCELSIOR T.C. HASSELT',series:'PD2
',subtitle:'met Laureys Elke • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1487253,naam:'Bauweleers Mike',initialen:'MB',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:1,toernooien:[TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG3
',subtitle:'met Lize Cans • poule • 8 mrt 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:85819,naam:'Binst Elke',initialen:'EB',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:514142,naam:'Bojkova Toni',initialen:'TB',geslacht:'V',ranking:300,verwachtRanking:300,wins:7,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Van Severen Evie • finale • 15 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Van Severen Evie • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:274998,naam:'Bosteels Kristof',initialen:'KB',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true)]),
  SpelerDetail(id:1622713,naam:'Calant Vincent',initialen:'VC',geslacht:'M',ranking:300,verwachtRanking:300,wins:1,losses:2,toernooien:[TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PH3
',subtitle:'met Van haesendonck Kevin • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:797863,naam:'Caluwaerts Gerry',initialen:'GC',geslacht:'M',ranking:300,verwachtRanking:400,wins:15,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PG3
',subtitle:'met Renier Evelien • finale • 1 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Wuyts Noël • 1/4 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Rigel Taeymans • 1/4 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG3
',subtitle:'met Kim Chantillon • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG3
',subtitle:'met Langendries Ellen • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Praet Steven • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1455650,naam:'Crabbé Kim',initialen:'KC',geslacht:'V',ranking:300,verwachtRanking:300,wins:5,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD3
',subtitle:'met Swinnen Laura • 1/4 finale • 8 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PD3
',subtitle:'met Swinnen Laura • poule • 4 jan 2026',wins:1,losses:1,isInterclub:false)]),
  SpelerDetail(id:1630865,naam:'De Clerck Koen',initialen:'KD',geslacht:'M',ranking:300,verwachtRanking:200,wins:3,losses:16,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PH3
',subtitle:'met Adriaensen Joris • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Adriaensen Joris • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Garmyn Rebecca • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Adriaensen Joris • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Crotteux Katlijn • poule • 11 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1670338,naam:'De Coster Yoni',initialen:'YD',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:339016,naam:'De Groote Valerie',initialen:'VD',geslacht:'V',ranking:300,verwachtRanking:300,wins:6,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Mellaerts Evelyne • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1446455,naam:'Deboutte Daan',initialen:'DD',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true)]),
  SpelerDetail(id:1493823,naam:'Deputter Robin',initialen:'RD',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true)]),
  SpelerDetail(id:978962,naam:'Desaever Joachim',initialen:'JD',geslacht:'M',ranking:300,verwachtRanking:300,wins:9,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH3
',subtitle:'met Geurts Erwin • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Geurts Erwin • 1/4 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Geurts Erwin • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH3
',subtitle:'met Claes Niels • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Claes Niels • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1550815,naam:'Dries De Keyser',initialen:'KD',geslacht:'M',ranking:300,verwachtRanking:300,wins:5,losses:3,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Jarne Van Huyck • 1/2 finale • 22 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Macquoy Ruben • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1377136,naam:'Dunon Gilles',initialen:'GD',geslacht:'M',ranking:300,verwachtRanking:200,wins:4,losses:12,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/3 matchen gewonnen',wins:0,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Masala Lori • 1/8 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Hendrickx Wim • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Masala Lori • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. SMASH KERMT',series:'PH3
',subtitle:'met Masala Lori • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:244810,naam:'Eerdekens Matisse',initialen:'ME',geslacht:'M',ranking:300,verwachtRanking:400,wins:11,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Geurts Erwin • 1/2 finale • 18 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'SPORTPASSIE',series:'PH4
',subtitle:'met Van Rompuy Aaron • 1/4 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Bogaerts Joren • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH4
',subtitle:'met Christens Quint • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1272576,naam:'Elsen Jessie',initialen:'JE',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1512954,naam:'Fabré Pieter',initialen:'PF',geslacht:'M',ranking:300,verwachtRanking:300,wins:4,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true)]),
  SpelerDetail(id:1572637,naam:'Florens Kris',initialen:'KF',geslacht:'M',ranking:300,verwachtRanking:300,wins:3,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true)]),
  SpelerDetail(id:1472908,naam:'Geudens Katia',initialen:'KG',geslacht:'V',ranking:300,verwachtRanking:300,wins:6,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/7 matchen gewonnen',wins:4,losses:3,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Meulders Jorn • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD3
',subtitle:'met Fransen Sofie • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Meulders Jorn • poule • 18 jan 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:516094,naam:'Geurts Erwin',initialen:'EG',geslacht:'M',ranking:300,verwachtRanking:300,wins:18,losses:17,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/7 matchen gewonnen',wins:2,losses:5,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Van Maele Andrew • finale • 15 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH3
',subtitle:'met Desaever Joachim • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Eerdekens Matisse • 1/2 finale • 18 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Desaever Joachim • 1/4 finale • 28 dec 2025',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Desaever Joachim • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Sente Sofie • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Botz Jasmijn',series:'PH61
',subtitle:'met Van nerum Bert • 1/8 finale • 8 feb 2026',wins:0,losses:1,isInterclub:false)]),
  SpelerDetail(id:1765272,naam:'Glen Glorieux',initialen:'GG',geslacht:'M',ranking:300,verwachtRanking:400,wins:22,losses:16,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Zandecki Alain • finale • 8 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH3
',subtitle:'met Masala Lori • 1/4 finale • 11 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Van Maele Andrew • 1/4 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Vleminckx Gino • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PH3
',subtitle:'met Masala Lori • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Joachim Vervloesem • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG3
',subtitle:'met Mellaerts Evelyne • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Joachim Vervloesem • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:877135,naam:'Harapin Didier',initialen:'DH',geslacht:'M',ranking:300,verwachtRanking:300,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:104037,naam:'Hartiel Joeri',initialen:'JH',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1566966,naam:'Hendrickx Wim',initialen:'WH',geslacht:'M',ranking:300,verwachtRanking:200,wins:1,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/5 matchen gewonnen',wins:0,losses:5,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Dunon Gilles • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1611404,naam:'Infante Viancha Andrea Milena',initialen:'MI',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:636984,naam:'JOhannes Eneman',initialen:'EJ',geslacht:'M',ranking:300,verwachtRanking:300,wins:5,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true),TournamentResult(title:'HERENTALSE',series:'PH3
',subtitle:'met Macquoy Ruben • 1/2 finale • 1 feb 2026',wins:3,losses:1,isInterclub:false)]),
  SpelerDetail(id:1573717,naam:'Janssens Joran',initialen:'JJ',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:955065,naam:'Jochmans Frederik',initialen:'FJ',geslacht:'M',ranking:300,verwachtRanking:300,wins:4,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true)]),
  SpelerDetail(id:1615403,naam:'Jonckers Steff',initialen:'SJ',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1580792,naam:'Justens Raïsa',initialen:'RJ',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1604930,naam:'Kiesecoms Kizzy',initialen:'KK',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:463380,naam:'Kim Chantillon',initialen:'CK',geslacht:'V',ranking:300,verwachtRanking:300,wins:8,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PG3
',subtitle:'met Caluwaerts Gerry • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PD3
',subtitle:'met Meyhi Davina • 1/2 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Meyhi Davina • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Meyhi Davina • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:970985,naam:'Lambrechts Daan',initialen:'DL',geslacht:'M',ranking:300,verwachtRanking:400,wins:20,losses:14,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Rigel Taeymans • finale • 15 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Van Eycken Frank • 1/4 finale • 25 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Chen Kelian • 1/2 finale • 28 dec 2025',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Janssens Manu • 1/4 finale • 22 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'HANGAR PADEL CLUB',series:'PJU1
',subtitle:'met Koeck Mats • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'BRUGHIA',series:'PJU1
',subtitle:'met De Zutter Briek • 1/4 finale • 4 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Lismont Roel • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1588562,naam:'Langendries Ellen',initialen:'EL',geslacht:'V',ranking:300,verwachtRanking:300,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'SOLTO',series:'PG3
',subtitle:'met Caluwaerts Gerry • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1697935,naam:'Leclercq Cathy',initialen:'CL',geslacht:'V',ranking:300,verwachtRanking:200,wins:0,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/4 matchen gewonnen',wins:0,losses:4,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Sente Sofie • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Kottas Rudy • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1511753,naam:'Lismont Roel',initialen:'RL',geslacht:'M',ranking:300,verwachtRanking:300,wins:7,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Chen Kelian • 1/2 finale • 4 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Lambrechts Daan • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1578961,naam:'Lize Cans',initialen:'CL',geslacht:'V',ranking:300,verwachtRanking:300,wins:2,losses:1,toernooien:[TournamentResult(title:'TENNISCENTRUM ALKEN',series:'PG3
',subtitle:'met Bauweleers Mike • poule • 8 mrt 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:1364935,naam:'Macquoy Ruben',initialen:'RM',geslacht:'M',ranking:300,verwachtRanking:400,wins:8,losses:4,toernooien:[TournamentResult(title:'HERENTALSE',series:'PH3
',subtitle:'met Triantafillidis Zacharias • finale • 8 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'HERENTALSE',series:'PH3
',subtitle:'met JOhannes Eneman • 1/2 finale • 1 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Dries De Keyser • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1641710,naam:'Masala Lori',initialen:'LM',geslacht:'M',ranking:300,verwachtRanking:300,wins:13,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Triantafillidis Zacharias • 1/4 finale • 15 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH3
',subtitle:'met Glen Glorieux • 1/4 finale • 11 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'PADELCLUB CIRCUIT ZOLDER',series:'PH3
',subtitle:'met Glen Glorieux • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Dunon Gilles • 1/8 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Dunon Gilles • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. SMASH KERMT',series:'PH3
',subtitle:'met Dunon Gilles • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1606390,naam:'Mellaerts Evelyne',initialen:'EM',geslacht:'V',ranking:300,verwachtRanking:300,wins:17,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Verjans Dries • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PG3
',subtitle:'met Verjans Dries • 1/4 finale • 1 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD3
',subtitle:'met Renier Evelien • 1/4 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met De Groote Valerie • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PG3
',subtitle:'met Glen Glorieux • 1/4 finale • 15 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:536051,naam:'Meulders Jorn',initialen:'JM',geslacht:'M',ranking:300,verwachtRanking:400,wins:11,losses:18,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/9 matchen gewonnen',wins:3,losses:6,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Schaffers Maxime • finale • 4 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Van Goolen Brent • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH4
',subtitle:'met Van Goolen Brent • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Geudens Katia • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Van Goolen Brent • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Geudens Katia • poule • 18 jan 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:1521863,naam:'Meyhi Davina',initialen:'DM',geslacht:'V',ranking:300,verwachtRanking:300,wins:8,losses:8,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/3 matchen gewonnen',wins:3,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lille',series:'PD3
',subtitle:'met Kim Chantillon • 1/2 finale • 8 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Kim Chantillon • poule • 8 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD3
',subtitle:'met Maton Eveline • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Kim Chantillon • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1611591,naam:'Michiels Annelies',initialen:'AM',geslacht:'V',ranking:300,verwachtRanking:300,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:602272,naam:'Nijs Vincent',initialen:'VN',geslacht:'M',ranking:300,verwachtRanking:300,wins:6,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Van Severen Evie • 1/2 finale • 28 dec 2025',wins:4,losses:1,isInterclub:false)]),
  SpelerDetail(id:201286,naam:'Renier Evelien',initialen:'ER',geslacht:'V',ranking:300,verwachtRanking:400,wins:15,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'5/5 matchen gewonnen',wins:5,losses:0,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PG3
',subtitle:'met Caluwaerts Gerry • finale • 1 feb 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD3
',subtitle:'met Mellaerts Evelyne • 1/4 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lille',series:'PG4
',subtitle:'met Meervis Bert • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Serre Sharina • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1476319,naam:'Reszczynski Albert',initialen:'AR',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true)]),
  SpelerDetail(id:39457,naam:'Sente Sofie',initialen:'SS',geslacht:'V',ranking:300,verwachtRanking:300,wins:3,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Geurts Erwin • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Leclercq Cathy • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:828942,naam:'Smets Mark',initialen:'MS',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:0,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true)]),
  SpelerDetail(id:365459,naam:'Smets Nico',initialen:'NS',geslacht:'M',ranking:300,verwachtRanking:400,wins:22,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'5/5 matchen gewonnen',wins:5,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met De Groeve Anthony • finale • 28 dec 2025',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Chen Kelian • finale • 11 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met De Groeve Anthony • 1/2 finale • 25 jan 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Batthyany Bo • 1/2 finale • 8 mrt 2026',wins:2,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Boeckmans Ivan • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:197988,naam:'Sophie Savonet',initialen:'SS',geslacht:'V',ranking:300,verwachtRanking:300,wins:7,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met De Geyter Sophie • 1/2 finale • 8 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Joachim Vervloesem • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1148987,naam:'Suskind Alain',initialen:'AS',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1455646,naam:'Swinnen Laura',initialen:'LS',geslacht:'V',ranking:300,verwachtRanking:300,wins:7,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/3 matchen gewonnen',wins:3,losses:0,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD3
',subtitle:'met Crabbé Kim • 1/4 finale • 8 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PD3
',subtitle:'met Crabbé Kim • poule • 4 jan 2026',wins:1,losses:1,isInterclub:false)]),
  SpelerDetail(id:614333,naam:'Thevissen Geertrui',initialen:'GT',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:629480,naam:'Van Coillie Bram',initialen:'BV',geslacht:'M',ranking:300,verwachtRanking:300,wins:4,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Nascimento Carlos • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Nascimento Carlos • poule • 1 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:21287,naam:'Van Eycken Frank',initialen:'FV',geslacht:'M',ranking:300,verwachtRanking:400,wins:9,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/1 matchen gewonnen',wins:1,losses:0,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Lambrechts Daan • 1/4 finale • 25 jan 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Reynaerts Robby • poule • 4 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1615628,naam:'Van Laer Karlien',initialen:'KV',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1689556,naam:'Van Maele Andrew',initialen:'AV',geslacht:'M',ranking:300,verwachtRanking:300,wins:13,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Geurts Erwin • finale • 15 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Glen Glorieux • 1/4 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Chen Kelian • 1/4 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Verbruggen Nancy • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1646109,naam:'Van Peer Koen',initialen:'KV',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:626754,naam:'Van Severen Evie',initialen:'EV',geslacht:'V',ranking:300,verwachtRanking:400,wins:12,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Bojkova Toni • finale • 15 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG3
',subtitle:'met Nijs Vincent • 1/2 finale • 28 dec 2025',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PD3
',subtitle:'met Bojkova Toni • 1/2 finale • 4 jan 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:1630633,naam:'Van haesendonck Kevin',initialen:'KV',geslacht:'M',ranking:300,verwachtRanking:300,wins:1,losses:2,toernooien:[TournamentResult(title:'TENNIS & PADEL DE NETHE',series:'PH3
',subtitle:'met Calant Vincent • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1397648,naam:'Vanhemelen Kristof',initialen:'KV',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:390207,naam:'Verbruggen Nancy',initialen:'NV',geslacht:'V',ranking:300,verwachtRanking:200,wins:0,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/4 matchen gewonnen',wins:0,losses:4,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PG3
',subtitle:'met Van Maele Andrew • poule • 15 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:711041,naam:'Verbruggen Pepijn',initialen:'PV',geslacht:'M',ranking:300,verwachtRanking:300,wins:4,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'T.C. KROMVELD',series:'PH3
',subtitle:'met Branders Tim • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:909578,naam:'Vernaillen Nikita',initialen:'NV',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1643861,naam:'Vleminckx Gino',initialen:'GV',geslacht:'M',ranking:300,verwachtRanking:400,wins:22,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Wuyts Noël • finale • 1 feb 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Artois Jenthe • 1/2 finale • 25 jan 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Wuyts Noël • 1/4 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Glen Glorieux • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Behets Pieter • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Wuyts Noël • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:450683,naam:'Volckaerts Ilse',initialen:'IV',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1611708,naam:'Weckhuyzen Leen',initialen:'LW',geslacht:'V',ranking:300,verwachtRanking:300,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:1585475,naam:'Weets Tristan',initialen:'TW',geslacht:'M',ranking:300,verwachtRanking:300,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1810595,naam:'Wuyts Noël',initialen:'NW',geslacht:'M',ranking:300,verwachtRanking:400,wins:17,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Vleminckx Gino • finale • 1 feb 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Vleminckx Gino • 1/4 finale • 8 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Caluwaerts Gerry • 1/4 finale • 15 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH3
',subtitle:'met Vleminckx Gino • 1/4 finale • 4 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:706006,naam:'Wynants Jarne',initialen:'JW',geslacht:'M',ranking:300,verwachtRanking:300,wins:2,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Ceunen Jannick • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1778521,naam:'Zandecki Alain',initialen:'AZ',geslacht:'M',ranking:300,verwachtRanking:300,wins:6,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH3
',subtitle:'met Glen Glorieux • finale • 8 feb 2026',wins:5,losses:1,isInterclub:false)]),
  SpelerDetail(id:1506038,naam:'Braes Stef',initialen:'SB',geslacht:'M',ranking:400,verwachtRanking:400,wins:4,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Dendooven Dean • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. DE CHALET',series:'PH4
',subtitle:'met Van den Berckt Jan • poule • 28 dec 2025',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Dendooven Dean • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1629566,naam:'Branders Gerben',initialen:'GB',geslacht:'M',ranking:400,verwachtRanking:400,wins:3,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Christens Quint • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Christens Quint • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1670337,naam:'Carton Dylan',initialen:'DC',geslacht:'M',ranking:400,verwachtRanking:400,wins:4,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/6 matchen gewonnen',wins:4,losses:2,isInterclub:true)]),
  SpelerDetail(id:854319,naam:'Christens Quint',initialen:'QC',geslacht:'M',ranking:400,verwachtRanking:400,wins:10,losses:16,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'SPORTPASSIE',series:'PG4
',subtitle:'met Loockx Sofie • finale • 8 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH4
',subtitle:'met Eerdekens Matisse • poule • 8 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Branders Gerben • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Branders Gerben • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Fremau Katty • 1/2 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Dobbelaire Anja • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Borsu Reno • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1522190,naam:'Claeys David',initialen:'DC',geslacht:'M',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:38043,naam:'Croimans Stefan',initialen:'SC',geslacht:'M',ranking:400,verwachtRanking:500,wins:16,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'3/3 matchen gewonnen',wins:3,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lille',series:'PH4
',subtitle:'met Jochmans Mario • finale • 28 dec 2025',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jochmans Mario • 1/2 finale • 8 mrt 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Willems Steve • 1/4 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1722289,naam:'De Becker Nick',initialen:'ND',geslacht:'M',ranking:400,verwachtRanking:300,wins:3,losses:13,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jonne Davy • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jehoul Tijs • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jonne Davy • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jehoul Tijs • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:572648,naam:'De Cuyper Annelies',initialen:'AD',geslacht:'V',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1762329,naam:'De Wit Niels',initialen:'ND',geslacht:'M',ranking:400,verwachtRanking:400,wins:2,losses:1,toernooien:[TournamentResult(title:'SOLTO',series:'PG5
',subtitle:'met Van Aerschot Yente • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:1460035,naam:'Deboutte Willem',initialen:'WD',geslacht:'M',ranking:400,verwachtRanking:400,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/5 matchen gewonnen',wins:2,losses:3,isInterclub:true)]),
  SpelerDetail(id:1564145,naam:'Dendooven Dean',initialen:'DD',geslacht:'M',ranking:400,verwachtRanking:400,wins:9,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Joachim Vervloesem • 1/2 finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Braes Stef • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Braes Sooi • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Braes Stef • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:122946,naam:'Dobbelaire Anja',initialen:'AD',geslacht:'V',ranking:400,verwachtRanking:300,wins:1,losses:5,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Christens Quint • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'PADELLAND',series:'PD4
',subtitle:'met Poulipoulis Ellen • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1444446,naam:'Fremau Katty',initialen:'KF',geslacht:'V',ranking:400,verwachtRanking:400,wins:5,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/1 matchen gewonnen',wins:1,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PD4
',subtitle:'met Daniels Sophie • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Christens Quint • 1/2 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:1356770,naam:'Jehoul Tijs',initialen:'TJ',geslacht:'M',ranking:400,verwachtRanking:300,wins:5,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/4 matchen gewonnen',wins:4,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jonne Davy • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jonne Davy • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met De Becker Nick • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met De Becker Nick • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:23058,naam:'Joachim Vervloesem',initialen:'VJ',geslacht:'M',ranking:400,verwachtRanking:400,wins:9,losses:10,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Dendooven Dean • 1/2 finale • 15 feb 2026',wins:4,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Glen Glorieux • 1/4 finale • 1 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PG4
',subtitle:'met Sophie Savonet • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Glen Glorieux • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1724280,naam:'Jonne Davy',initialen:'DJ',geslacht:'M',ranking:400,verwachtRanking:400,wins:6,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met De Becker Nick • poule • 28 dec 2025',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jehoul Tijs • poule • 25 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Jehoul Tijs • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met De Becker Nick • poule • 15 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1630209,naam:'Laureys Gregory',initialen:'GL',geslacht:'M',ranking:400,verwachtRanking:400,wins:1,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true)]),
  SpelerDetail(id:703236,naam:'Lenaerts Sander',initialen:'SL',geslacht:'M',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:791172,naam:'Loosen Kris',initialen:'KL',geslacht:'M',ranking:400,verwachtRanking:400,wins:0,losses:3,toernooien:[TournamentResult(title:'SOLTO',series:'PH5
',subtitle:'met Borsu Reno • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1417466,naam:'Meervis Bert',initialen:'BM',geslacht:'M',ranking:400,verwachtRanking:400,wins:1,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lille',series:'PG4
',subtitle:'met Renier Evelien • poule • 15 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:686335,naam:'Nuyts Jeroen',initialen:'JN',geslacht:'M',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1448490,naam:'Petré Lore',initialen:'LP',geslacht:'V',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:877134,naam:'Praet Steven',initialen:'SP',geslacht:'M',ranking:400,verwachtRanking:400,wins:6,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/1 matchen gewonnen',wins:1,losses:0,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Puttevils Jan • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Caluwaerts Gerry • poule • 22 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:1642566,naam:'Puttevils Jan',initialen:'JP',geslacht:'M',ranking:400,verwachtRanking:400,wins:10,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Praet Steven • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Plattau Jelle • poule • 8 feb 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:1589302,naam:'Reweghs Bart',initialen:'BR',geslacht:'M',ranking:400,verwachtRanking:400,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:136482,naam:'Tuerlinckx Koen',initialen:'KT',geslacht:'M',ranking:400,verwachtRanking:300,wins:1,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/4 matchen gewonnen',wins:0,losses:4,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Van nerum Bert • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:593776,naam:'Van Heffen Tom',initialen:'TV',geslacht:'M',ranking:400,verwachtRanking:500,wins:11,losses:4,toernooien:[TournamentResult(title:'T.C.DE WEHZEL',series:'PH4
',subtitle:'met Obrist Nicolas • finale • 14 mrt 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Silvrants Sam • finale • 15 feb 2026',wins:4,losses:2,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH4
',subtitle:'met Obrist Nicolas • 1/4 finale • 8 feb 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:982785,naam:'Van Rompuy Aaron',initialen:'AV',geslacht:'M',ranking:400,verwachtRanking:400,wins:5,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/6 matchen gewonnen',wins:2,losses:4,isInterclub:true),TournamentResult(title:'SPORTPASSIE',series:'PH4
',subtitle:'met Eerdekens Matisse • 1/4 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH5
',subtitle:'met Borsu Reno • poule • 15 feb 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:796207,naam:'Van den Berckt Jan',initialen:'JV',geslacht:'M',ranking:400,verwachtRanking:400,wins:13,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/5 matchen gewonnen',wins:3,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PH4
',subtitle:'met Smets Nicolas • finale • 22 feb 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Schroven Michiel • finale • 15 mrt 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'T.C. DE CHALET',series:'PH4
',subtitle:'met Braes Stef • poule • 28 dec 2025',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:415149,naam:'Van nerum Bert',initialen:'BV',geslacht:'M',ranking:400,verwachtRanking:400,wins:3,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Tuerlinckx Koen • poule • 1 mrt 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Botz Jasmijn',series:'PH61
',subtitle:'met Geurts Erwin • 1/8 finale • 8 feb 2026',wins:0,losses:1,isInterclub:false)]),
  SpelerDetail(id:1432715,naam:'Vandenwyngaert Sabrina',initialen:'SV',geslacht:'V',ranking:400,verwachtRanking:400,wins:2,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true)]),
  SpelerDetail(id:304645,naam:'Vernaillen Andy',initialen:'AV',geslacht:'M',ranking:400,verwachtRanking:400,wins:1,losses:2,toernooien:[TournamentResult(title:'T.C. KROMVELD',series:'PH4
',subtitle:'met Filip Cannaerts • poule • 11 jan 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:1611257,naam:'Willems Steve',initialen:'SW',geslacht:'M',ranking:400,verwachtRanking:400,wins:4,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/1 matchen gewonnen',wins:1,losses:0,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Croimans Stefan • 1/4 finale • 18 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:833662,naam:'Wouters Dries',initialen:'DW',geslacht:'M',ranking:400,verwachtRanking:400,wins:6,losses:9,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/1 matchen gewonnen',wins:0,losses:1,isInterclub:true),TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Heijlen Ben • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Van Leerberghe Bert • poule • 18 jan 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH4
',subtitle:'met Van Leerberghe Bert • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:102495,naam:'Adriaensen Vincent',initialen:'VA',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:645307,naam:'Beyens Steven',initialen:'SB',geslacht:'M',ranking:500,verwachtRanking:500,wins:2,losses:2,toernooien:[TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Vanneste Jonathan • 1/4 finale • 11 jan 2026',wins:2,losses:2,isInterclub:false)]),
  SpelerDetail(id:121472,naam:'Borsu Reno',initialen:'RB',geslacht:'M',ranking:500,verwachtRanking:400,wins:6,losses:17,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/6 matchen gewonnen',wins:3,losses:3,isInterclub:true),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH5
',subtitle:'met Verhaegen Cedric • poule • 15 mrt 2026',wins:1,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PG5
',subtitle:'met Wintmolders Sien • 1/4 finale • 15 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH5
',subtitle:'met Van Rompuy Aaron • poule • 15 feb 2026',wins:0,losses:2,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH5
',subtitle:'met Loosen Kris • poule • 25 jan 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH5
',subtitle:'met Jochmans Mario • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Christens Quint • poule • 1 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:82354,naam:'Christiaen Manu',initialen:'MC',geslacht:'M',ranking:500,verwachtRanking:500,wins:5,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'T.C. WIMBLEDON',series:'PH5
',subtitle:'met Deboeck Pieter • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Deboeck Pieter • 1/4 finale • 18 jan 2026',wins:1,losses:3,isInterclub:false)]),
  SpelerDetail(id:1628752,naam:'Cortens Wouter',initialen:'WC',geslacht:'M',ranking:500,verwachtRanking:500,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:1776910,naam:'De Coster Jef',initialen:'JD',geslacht:'M',ranking:500,verwachtRanking:700,wins:12,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Verdrengh Steven • finale • 4 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Verdrengh Steven • finale • 22 feb 2026',wins:4,losses:1,isInterclub:false)]),
  SpelerDetail(id:1613200,naam:'Deboeck Pieter',initialen:'PD',geslacht:'M',ranking:500,verwachtRanking:500,wins:6,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/2 matchen gewonnen',wins:2,losses:0,isInterclub:true),TournamentResult(title:'T.C. WIMBLEDON',series:'PH5
',subtitle:'met Christiaen Manu • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Christiaen Manu • 1/4 finale • 18 jan 2026',wins:1,losses:3,isInterclub:false)]),
  SpelerDetail(id:1458462,naam:'Heijlen Ben',initialen:'BH',geslacht:'M',ranking:500,verwachtRanking:500,wins:15,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'5/6 matchen gewonnen',wins:5,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Vanderheyden Roeland • 1/2 finale • 1 mrt 2026',wins:3,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Thys Jarno • 1/2 finale • 4 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Thys Jarno • 1/2 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Wouters Dries • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:375536,naam:'Leyers Yves',initialen:'YL',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1190307,naam:'Lichtert Glen',initialen:'GL',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:606440,naam:'Megchun-Ruiz Franklin',initialen:'FM',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:749856,naam:'Nijs Lander',initialen:'LN',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:3,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH7
',subtitle:'met De Greef Nicolas • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:600229,naam:'Nils Vandeput',initialen:'VN',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:6,toernooien:[TournamentResult(title:'P&T DE VLOER',series:'PH7
',subtitle:'met Dobrescu Cornel Alexandru • poule • 8 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PH7
',subtitle:'met Machiels Kevin • poule • 4 jan 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:652012,naam:'Smets Enzo',initialen:'ES',geslacht:'M',ranking:500,verwachtRanking:500,wins:2,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/3 matchen gewonnen',wins:2,losses:1,isInterclub:true)]),
  SpelerDetail(id:1470306,naam:'Spruyt Jelle',initialen:'JS',geslacht:'M',ranking:500,verwachtRanking:500,wins:6,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'2/4 matchen gewonnen',wins:2,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met Medjahed Jamel • finale • 15 feb 2026',wins:4,losses:2,isInterclub:false)]),
  SpelerDetail(id:370850,naam:'Steffi Hendrickx',initialen:'HS',geslacht:'V',ranking:500,verwachtRanking:500,wins:3,losses:6,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Van Aerschot Charlotte • finale • 8 feb 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Van Aerschot Charlotte • poule • 15 feb 2026',wins:1,losses:2,isInterclub:false)]),
  SpelerDetail(id:392152,naam:'Van Aerschot Yente',initialen:'YV',geslacht:'V',ranking:500,verwachtRanking:500,wins:10,losses:3,toernooien:[TournamentResult(title:'T.C. KROMVELD',series:'PD5
',subtitle:'met Van Aerschot Charlotte • finale • 25 jan 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'T.C. KROMVELD',series:'PD5
',subtitle:'met Breekweg Phaedra • 1/4 finale • 22 feb 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PD5
',subtitle:'met Hosten Sophie • 1/2 finale • 8 feb 2026',wins:2,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PG5
',subtitle:'met De Wit Niels • poule • 4 jan 2026',wins:2,losses:1,isInterclub:false)]),
  SpelerDetail(id:1332661,naam:'Van Diest Wim',initialen:'WV',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1527413,naam:'Van der borght Bert',initialen:'BV',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1347295,naam:'Vanleene Steven',initialen:'SV',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:267865,naam:'Verdrengh Steven',initialen:'SV',geslacht:'M',ranking:500,verwachtRanking:700,wins:20,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'4/5 matchen gewonnen',wins:4,losses:1,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met De Coster Jef • finale • 4 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'SOLTO',series:'PH5
',subtitle:'met Raimondo Fabrizio • finale • 25 jan 2026',wins:6,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH5
',subtitle:'met De Coster Jef • finale • 22 feb 2026',wins:4,losses:1,isInterclub:false)]),
  SpelerDetail(id:1148327,naam:'Wierinckx Giovanni',initialen:'GW',geslacht:'M',ranking:500,verwachtRanking:500,wins:0,losses:2,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/2 matchen gewonnen',wins:0,losses:2,isInterclub:true)]),
  SpelerDetail(id:322945,naam:'De Greef Nicolas',initialen:'ND',geslacht:'M',ranking:700,verwachtRanking:500,wins:1,losses:11,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'Balls And More - Lubbeek',series:'PH7
',subtitle:'met Dirickx Pim • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH7
',subtitle:'met Donvil Willem • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH7
',subtitle:'met Nijs Lander • poule • 8 mrt 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:627602,naam:'Franssen Jan',initialen:'JF',geslacht:'M',ranking:700,verwachtRanking:700,wins:2,losses:3,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/3 matchen gewonnen',wins:1,losses:2,isInterclub:true),TournamentResult(title:'Botz Jasmijn',series:'PH41
',subtitle:'met Lambrechts Michael • 1/4 finale • 8 feb 2026',wins:1,losses:1,isInterclub:false)]),
  SpelerDetail(id:600236,naam:'Geerkens Bram',initialen:'BG',geslacht:'M',ranking:700,verwachtRanking:700,wins:6,losses:8,toernooien:[TournamentResult(title:'Mol Tennis en Padel Club',series:'PH7
',subtitle:'met Machiels Kevin • 1/4 finale • 8 mrt 2026',wins:3,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH7
',subtitle:'met Machiels Kevin • 1/4 finale • 1 mrt 2026',wins:2,losses:2,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH7
',subtitle:'met Vandersloten Pieter-Jan • poule • 22 feb 2026',wins:1,losses:2,isInterclub:false),TournamentResult(title:'T.C. GRAND SLAM TIENEN',series:'PH7
',subtitle:'met Schauwers Arne • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:510754,naam:'Haesevoets Hans',initialen:'HH',geslacht:'M',ranking:700,verwachtRanking:700,wins:3,losses:7,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/4 matchen gewonnen',wins:1,losses:3,isInterclub:true),TournamentResult(title:'Mol Tennis en Padel Club',series:'PH7
',subtitle:'met Westhof Bert • poule • 8 mrt 2026',wins:2,losses:1,isInterclub:false),TournamentResult(title:'T.C. DE CHALET',series:'PH7
',subtitle:'met Walbers Jonas • poule • 1 feb 2026',wins:0,losses:3,isInterclub:false)]),
  SpelerDetail(id:207892,naam:'Kinable Roel',initialen:'RK',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:693021,naam:'Koopmansch Ignace',initialen:'IK',geslacht:'M',ranking:700,verwachtRanking:1000,wins:19,losses:5,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'1/2 matchen gewonnen',wins:1,losses:1,isInterclub:true),TournamentResult(title:'T.C. DE CHALET',series:'PH7
',subtitle:'met Vereecke Noa • finale • 4 jan 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'P&T DE VLOER',series:'PH7
',subtitle:'met Vandevenne Jens • finale • 1 mrt 2026',wins:5,losses:1,isInterclub:false),TournamentResult(title:'T.C. HEIVELD',series:'PH7
',subtitle:'met Op de Locht Dries • finale • 8 feb 2026',wins:5,losses:0,isInterclub:false),TournamentResult(title:'Balls And More - Lubbeek',series:'PH7
',subtitle:'met Vereecke Noa • 1/2 finale • 22 feb 2026',wins:3,losses:2,isInterclub:false)]),
  SpelerDetail(id:1577276,naam:'Lenaerts Maarten',initialen:'ML',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:1036386,naam:'Moureau Sebastien',initialen:'SM',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:4,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'0/4 matchen gewonnen',wins:0,losses:4,isInterclub:true)]),
  SpelerDetail(id:187238,naam:'Pans Jeroen',initialen:'JP',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:627600,naam:'Pauwels Ive',initialen:'IP',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:200165,naam:'Smets Ella',initialen:'ES',geslacht:'V',ranking:700,verwachtRanking:700,wins:0,losses:2,toernooien:[TournamentResult(title:'TC KATTEBERG BILZEN',series:'PD7
',subtitle:'met Eylenbosch Bo • poule • 1 mrt 2026',wins:0,losses:2,isInterclub:false)]),
  SpelerDetail(id:958972,naam:'Tullen Jorrit',initialen:'JT',geslacht:'M',ranking:700,verwachtRanking:700,wins:3,losses:1,toernooien:[TournamentResult(title:'Interclub',series:'IC',subtitle:'3/4 matchen gewonnen',wins:3,losses:1,isInterclub:true)]),
  SpelerDetail(id:216693,naam:'Wierinckx Wim',initialen:'WW',geslacht:'M',ranking:700,verwachtRanking:700,wins:0,losses:0,toernooien:[]),
  SpelerDetail(id:195041,naam:'Lambrechts Michael',initialen:'ML',geslacht:'M',ranking:1000,verwachtRanking:1000,wins:1,losses:3,toernooien:[TournamentResult(title:'Botz Jasmijn',series:'PH41
',subtitle:'met Franssen Jan • 1/4 finale • 8 feb 2026',wins:1,losses:1,isInterclub:false),TournamentResult(title:'Arenal Verrebroek',series:'PH1
',subtitle:'met Lenaerts Stijn • 1/8 finale • 15 mrt 2026',wins:0,losses:1,isInterclub:false),TournamentResult(title:'Fit-Out Padelclub',series:'PH1
',subtitle:'met Lenaerts Stijn • 1/16 finale • 25 jan 2026',wins:0,losses:1,isInterclub:false)]),
  SpelerDetail(id:523429,naam:'Lenaerts Stijn',initialen:'SL',geslacht:'M',ranking:1000,verwachtRanking:1000,wins:0,losses:2,toernooien:[TournamentResult(title:'Arenal Verrebroek',series:'PH1
',subtitle:'met Lambrechts Michael • 1/8 finale • 15 mrt 2026',wins:0,losses:1,isInterclub:false),TournamentResult(title:'Fit-Out Padelclub',series:'PH1
',subtitle:'met Lambrechts Michael • 1/16 finale • 25 jan 2026',wins:0,losses:1,isInterclub:false)]),
];

SpelerDetail? findSpelerByNaam(String naam) {
  try { return kSpelerDetails.firstWhere((s) => s.naam == naam); }
  catch (_) { return null; }
}

List<SpelerDetail> spelersByGeslacht(String g) =>
  kSpelerDetails.where((s) => s.geslacht == g).toList();