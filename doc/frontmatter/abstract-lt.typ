#import "../config/todo.typ": todo-inline

#heading(numbering: none, "Santrauka")

Magistro baigiamajame darbe nagrinėjamas itrio aliuminio granato (YAG) kietafazės sintezės reakcijos kompiuterinis modeliavimas. Sudarytas dvimatis reakcijos-difuzijos modelis, kuris, skirtingai nei ankstesni modeliai, apima ir tarpinių junginių YAM bei YAP susidarymą. Modelis sprendžiamas ADI metodu, įgyvendintu C++ kalba su Python sąsajomis (angl. _bindings_), o skaitinio sprendinio korektiškumas patikrintas masės tvermės dėsniu. Pasiūlyti trys didesnių pradinių sąlygų konstravimo metodai ir parodyta, kad didinant modeliuojamą sritį reakcijos trukmės mediana nusistovi, todėl realaus dydžio erdvių modeliuoti nebūtina. Remiantis eksperimentiniais duomenimis, VU MIF HPC infrastruktūroje atlikta modelio parametrų paieška. Rasti parametrų rinkiniai atkartoja eksperimentines medžiagų masės dalis 2.6 procentinio punkto tikslumu.
