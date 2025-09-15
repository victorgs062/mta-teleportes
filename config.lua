config = { 
	['Comando Painel'] = 'teleportes'; -- Comando para abrir o painel de teleportes
	['Tecla Painel'] = 'F3'; -- Bind para abrir o painel
	['locais'] = { -- Nome, Pos(x,y,z), Dimensao, Interior, acl
		{'Departamento Policial', {1512.7249755859,-1674.6201171875,14.046875}, 0, 0, 'Admin'};
		{'Tunagem', {1534.1160888672,-1433.0109863281,13.546875}, 0, 0, 'Admin'};
		{'Hospital', {2033.3884277344,-1415.0610351562,16.9921875}, 0, 0, 'Admin'};
		{'Agencia empregos', {1153.7249755859,-1769.7794189453,16.59375}, 0, 0, 'Admin'};
		{'Concessionaria', {1727.6984863281,-1170.5989990234,23.828125}, 0, 0, 'Admin'};
		{'Banco Central', {592.12213134766,-1220.5809326172,17.848173141479}, 0, 0, 'Admin'};
		{'Maze Bank', {1575.1375732422,-1330.4625244141,16.484375}, 0, 0, 'Admin'};
		{'Base Pedagio', {1619.001953125,93.587730407715,37.443168640137}, 0, 0, 'Admin'};
		{'Base CJ', {2212.9963378906,-1742.7279052734,13.312515258789}, 0, 0, 'Admin'};
		{'Base Placa', {1373.4171142578,-934.17687988281,34.1875}, 0, 0, 'Admin'};
		{'Base Fazendinha', {-483.22674560547,-986.03210449219,25.082714080811}, 0, 0, 'Admin'};
		{'Base Jacare', {2877.6706542969,-1387.1837158203,10.921875}, 0, 0, 'Admin'};
		{'Lojinha 01', {778.7890625,-1430.5860595703,13.603005409241}, 0, 0, 'Admin'};
		{'Lojinha 02', {1371.4542236328,-1760.3176269531,13.570965766907}, 0, 0, 'Admin'};
		{'Lojinha 03', {1319.240234375,-880.96148681641,39.655364990234}, 0, 0, 'Admin'};
		{'Lojinha 04', {306.74447631836,-1881.5826416016,2.8042154312134}, 0, 0, 'Admin'};
		{'Lojinha 05', {2882.4548339844,-1963.5870361328,11.103925704956}, 0, 0, 'Admin'};
		{'Lojinha 06', {2118.1879882812,894.24969482422,10.81298828125}, 0, 0, 'Admin'};
		{'Lojinha 07', {2198.8134765625,2003.8767089844,10.855365753174}, 0, 0, 'Admin'};
		{'Lojinha 08', {-2643.9470214844,1348.6324462891,7.1595478057861}, 0, 0, 'Admin'};
	};
}

notify = {
    ['success'] = "success",
    ['warning'] = "warning",
    ['error'] = "error",
    ['info'] = "info"
};

geral = {
	['sNotify'] = function(element, message, type)
        return exports["[Infobox]"]:addNotification(element, message, notify[type]);
    end,
    ['cNotify'] = function(element, message, type)
        return exports["[Infobox]"]:addNotification(message, notify[type]);
    end
};