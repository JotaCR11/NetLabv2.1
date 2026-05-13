$(document).ready(function () {
    $("#divCargaViral_1").css("display", "none");
    $("#divCargaViral").css("display", "none");
    $("#divCD4").css("display", "none");
    $("#otros").css("display", "none");
    $("#divCVPCR").css("display", "none");
	$("#divCargaViral_2").css("display", "none");
    $(".criterio").click(function (evento) {
        var valor = $(this).val();
        if (valor == '2') {
            $("#divCargaViral").css("display", "block");
            $("#divCargaViral_1").css("display", "none");
            $("#divCD4").css("display", "none");
            $("#divCVPCR").css("display", "none");
			$("#divCargaViral_2").css("display", "none");
        } else if (valor == '3') {
            $("#divCargaViral").css("display", "none");
            $("#divCargaViral_1").css("display", "none");
            $("#divCD4").css("display", "block");
            $("#divCVPCR").css("display", "none");
			$("#divCargaViral_2").css("display", "none");
        } else if (valor == '6') {
            $("#divCargaViral").css("display", "none");
            $("#divCargaViral_1").css("display", "none");
            $("#divCD4").css("display", "none");
            $("#divCVPCR").css("display", "none");
			$("#divCargaViral_2").css("display", "block");
        } else if (valor == '7') {
            $("#divCargaViral").css("display", "none");
            $("#divCargaViral_1").css("display", "none");
            $("#divCD4").css("display", "none");
            $("#divCVPCR").css("display", "block");
			$("#divCargaViral_2").css("display", "none");
        }else if (valor == '1') {
            $("#divCargaViral_1").css("display", "block");
            $("#divCargaViral").css("display", "none");
            $("#divCD4").css("display", "none");
            $("#otros").css("display", "none");
			$("#divCargaViral_2").css("display", "none");
        }
    });
    $(".resultado").click(function (evento) {
        var valor = $(this).val();
        if (valor == 'arn') {
            $("#divCargaViral").css("display", "block");
            $("#divCD4").css("display", "none");
        } else {
            $("#divCargaViral").css("display", "none");
            $("#divCD4").css("display", "block");
        }
    });

    var myDate = new Date();
    var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
    var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
    var anio = myDate.getFullYear();
    //var fechaHoy = ObtenerFechaHoy();
    if ($("#datepickerDesde").val() == "") {
        var modDateYesterday = new Date(myDate - 86400000);
        var diaY = (modDateYesterday.getDate() >= 10) ? modDateYesterday.getDate() : "0" + modDateYesterday.getDate();
        var mesY = ((modDateYesterday.getMonth() + 1) >= 10) ? (modDateYesterday.getMonth() + 1) : "0" + (modDateYesterday.getMonth() + 1);
        var anioY = modDateYesterday.getFullYear();
        $("#datepickerDesde").val(diaY + "/" + mesY + "/" + anioY);
        //$("#datepickerHasta").val(fechaHoy);
        $("#datepickerHasta").val(dia + "/" + mes + "/" + anio);
        $(".datepickerHasta").setDatePickerWithMaxValue();
    }

    $("#datepickerDesde").kendoDatePicker({
        culture: "es-PE"
    });
    $("#datepickerHasta").kendoDatePicker({
        culture: "es-PE"
    });

    $("#btnEnviarGeno").on("click", function () {
        //drag and drop
        debugger;
        var drogasArray = [];
        $("body #tblrecibe td.classdroga").each(function (i, td) {
            var id = $(this).prop("id");
            drogasArray.push({ idDroga: id, valor: 1 });//Recibe Actualmente
        });

        $("body #tblrecibido td.classdroga").each(function (i, td) {
            var id = $(this).prop("id");
            drogasArray.push({ idDroga: id, valor: 2 });//Ha Recibido Antes
        });

        $("body #tblambos td.classdroga").each(function (i, td) {
            var id = $(this).prop("id");
            drogasArray.push({ idDroga: id, valor: 3 });//Ambos
        });

        console.log("drogasArray: ", drogasArray);
        console.log("JSON.stringify(drogasArray): ", JSON.stringify(drogasArray));
        $("#drogasarray").val(JSON.stringify(drogasArray));

        //pasar drogasArray como parametro en RegistroSolicitudGenotipificacion
        var criterio = $(':radio[name=criterio]:checked').val();
        if (criterio == 0 || criterio == undefined || criterio == '' || criterio == 4) {
            jAlert("Seleccione algún criterio para uso de la prueba de genotipificación", "Alerta");
            return false;
        }
        //var fechaHoy = ObtenerFechaHoy();
        ////var datojson = $('#validarDatos').val();
        ////var validaDatos = JSON.parse(datojson);

        //if (criterio == 1) {
        //    var resulCv = $('#resultadoCV').val();
        //    var FechaHoraEmisionCV = $('#FechaHoraEmisionCV').val();
        //    //var resulCv = resultado.replace(/[<,>.' 'A-Z/-]/gi, '');
        //    var ResCvLimp = resulCv.replace(/,/g, "");
        //    if (ResCvLimp < 1000) {
        //        jAlert("La Carga Viral debe ser mayor a 1000 copias para solicitar la genotipificación a partir de ARN, pase al criterio 3", "Alerta");
        //        return false;
        //    }
        //    if (resulCv == '' || resulCv == undefined || resulCv == null) {
        //        jAlert("El paciente no cuenta con un resultado de carga viral", "Alerta");
        //        return false;
        //    }
        //    var dFechas = restaFechas(FechaHoraEmisionCV, fechaHoy);
        //    if (dFechas > 180) {
        //        jAlert("La fecha de la ultima Carga Viral es mayor a 6 meses", "Alerta");
        //        return false;
        //    }
        //}
        //else if (criterio == 2) {
        //    var resultadoCV = $('#resultadoCV').val();
        //    var FechaHoraEmisionCV = $('#FechaHoraEmisionCV').val();
        //    var resultadoCV2 = $('#resultadoCV2').val();
        //    var FechaHoraEmisionCV2 = $('#FechaHoraEmisionCV2').val();
        //    var ResCvLimp = resultadoCV.replace(/,/g, "");
        //    var ResCvLimp2 = resultadoCV2.replace(/,/g, "");
        //    if (ResCvLimp < 1000 || ResCvLimp2 < 1000) {
        //        jAlert("La Carga Viral debe ser mayor a 1000 copias para solicitar la genotipificación a partir de ARN, pase al criterio 3", "Alerta");
        //        return false;
        //    }
        //    if (resultadoCV == '' || resultadoCV == undefined || resultadoCV == null || resultadoCV2 == '' || resultadoCV2 == undefined || resultadoCV2 == null) {
        //        jAlert("El paciente no cuenta con un resultado de carga viral", "Alerta");
        //        return false;
        //    }
        //    var dFechas = restaFechas(FechaHoraEmisionCV2, FechaHoraEmisionCV);
        //    if (dFechas > 28) {
        //        jAlert("La diferencia entre sus fechas de ambos resultados no debe exceder a 4 semanas", "Alerta");
        //        return false;
        //    }
        //    var fechaHoy = ObtenerFechaHoy();
        //    var dFechas2 = restaFechas(FechaHoraEmisionCV2, fechaHoy);
        //    if (dFechas > 90) {
        //        jAlert("La fecha del segundo resultado de carga viral debe estar comprendida dentro de los 3 primeros meses con respecto a la fecha de solicitud.", "Alerta");
        //        return false;
        //    }
        //}
        //else if (criterio == 3) {
        //    var ResultadoCD4 = $('#ResultadoCD4').val();
        //    var FechaResultadoCD4 = $('#FechaResultadoCD4').val();
        //    if (ResultadoCD4 < 100) {
        //        jAlert("El CD4 debe ser ≥100 para solicitar la genotipificación a partir de ADN", "Alerta");
        //        return false;
        //    }
        //    if (ResultadoCD4 == '' || ResultadoCD4 == undefined || ResultadoCD4 == null) {
        //        jAlert("El paciente no cuenta con un resultado de CD4", "Alerta");
        //        return false;
        //    }
        //    var fechaHoy = ObtenerFechaHoy();
        //    var dFechas = restaFechas(FechaResultadoCD4, fechaHoy);
        //    if (dFechas > 90) {
        //        jAlert("La fecha de el ultima CD4 es mayor a 3 meses", "Alerta");
        //        return false;
        //    }
        //    var resulCv = $('#resultadoCV').val();
        //    var FechaHoraEmisionCV = $('#FechaHoraEmisionCV').val();
        //    //var resulCv = resultado.replace(/[<,>.' 'A-Z/-]/gi, '');
        //    var ResCvLimp = resulCv.replace(/,/g, "");
        //    if (resulCv == '' || resulCv == undefined || resulCv == null) {
        //        jAlert("El paciente no cuenta con un resultado de carga viral", "Alerta");
        //        return false;
        //    }
        //    if (ResCvLimp < 500 || ResCvLimp > 1000) {
        //        jAlert("La Carga Viral debe estar entre 500 y menor de 1000 copias/ml.", "Alerta");
        //        return false;
        //    }
        //    var dFechas = restaFechas(FechaHoraEmisionCV, fechaHoy);
        //    if (dFechas > 90) {
        //        jAlert("La fecha de la ultima Carga Viral es mayor a 3 meses", "Alerta");
        //        return false;
        //    }
        //}
        //else if (criterio == 5) {
        //    var resulCv = $('#resultadoCV').val();
        //    if (resulCv != '') {
        //        jAlert("El paciente si cuenta con un resultado de Carga Viral", "Alerta");
        //        return false;
        //    }
        //}
        //else if (criterio == 6) {
        //    var resulCv = $('#resultadoCV').val();
        //    var FechaHoraEmisionCV = $('#FechaHoraEmisionCV').val();
           
        //    var dFechas = restaFechas(FechaHoraEmisionCV, fechaHoy);
        //    if (dFechas < 180) {
        //        jAlert("Fecha de Carga Viral es menor a 6 meses.", "Alerta");
        //        return false;
        //    }
        //}
        //else
        //{
        //    var resultadoT = $('#resultadoT').val();
        //    resultadoT = resultadoT.trim();
        //    if (resultadoT == '' || resultadoT == undefined || resultadoT == null || resultadoT == 'NO DETECTADO' || resultadoT == 'INDETERMINADO') {
        //        jAlert("El paciente no cuenta con un resultado de carga viral o PCR Detectado", "Alerta");
        //        return false;
        //    }
        //}
        var mensaje = validaDatos(criterio);
        if (mensaje != '') {
            jAlert(mensaje, 'Alerta');
            return false;
        }
        else {
            jAlert("La solicitud para el examen de Genotipificación se realizó satisfactoriamente", "Alerta");
            $("#btnEnviarGeno").css("display", "none");
        }
    });

    $("#btnEnviarTropismo").on("click", function () {
        debugger;
        //var codigoOrden = $("#CodigoOrden").val();
        //var idEstablecimiento = $("#idEstablecimiento").val();
        //var idCriterio = $(':radio[name=rbCriterio]:checked').val();
        var idCriterio = $(':radio[name=criterio]:checked').val();
        //var idResultado = $(':input[name=resultado]:checked').val();

        if (idCriterio == "" || idCriterio == undefined) {
            jAlert("Debe elegir un criterio de uso para la solicitud de Tropismo", "¡Alerta!");
            return false;
        }

        //var fechaTropismo = $("#datepickerfechaTropismo").val();
        //if (fechaTropismo == "" || fechaTropismo == undefined) {
        //    jAlert("Debe ingresar fecha de solicitud de Tropismo", "¡Alerta!");
        //    return false;
        //}
        //var fechaObtencion = $("#datepickerfechaObtencion").val();
        //if (fechaObtencion == "" || fechaObtencion == undefined) {
        //    jAlert("Debe ingresar fecha de obtención de Muestra", "¡Alerta!");
        //    return false;
        //}

        //if (idResultado == 'arn') {
        //    var fechacv = $("#FechaHoraEmisionCV").val();
        //    if (fechacv == "" || fechacv == undefined || fechacv == "No presenta") {
        //        jAlert("Solicitud no presenta fecha de resultado de la Carga Viral", "¡Alerta!");
        //        return false;
        //    }
        //    var resultadoCv = $("#resultadoCV").val().replace(/[<,>.' 'A-Z/-]/gi, '');
        //    if (resultadoCv < 1000) {
        //        jAlert("La CV debe ser ≥1000 para solicitar la prueba de Tropismo a partir de plasma.  Si el paciente presenta menos de 1000 copias, deberá solicitar la prueba a partir de ADN proviral", "¡Alerta!");
        //        return false;
        //    }
        //    var diascv = restaFechas(fechacv, fechaTropismo);
        //    if (diascv < 30) {
        //        jAlert("La fecha de solicitud de Tropismo debe ser mayor a 30 días con respecto a la fecha de la Carga Viral", "¡Alerta!");
        //        return false;
        //    } else if (diascv > 90) {
        //        alert("El tiempo entre la última CV y la solicitud de Tropismo debe ser menor a 3 meses. Se debe solicitar nueva CV si el paciente tiene buena adherencia", "¡Alerta!");
        //        return false;
        //    }
        //}
        //else if (idResultado == "adn") {
        //    var fechaCd4 = $("#FechaResultadoCD4").val();
        //    if (fechaCd4 == "" || fechaCd4 == undefined || fechaCd4 == "No presenta") {
        //        jAlert("Solicitud no presenta fecha de resultado de CD4", "¡Alerta!");
        //        return false;
        //    }

        //    var resultadoCD4 = $("#ResultadoCD4").val().replace(/[<,>.' 'A-Z/-]/gi, '');
        //    if (resultadoCv < 50) {
        //        jAlert("El CD4 debe ser ≥50 para solicitar la prueba de Tropismo a partir de sangre total.  Si el paciente presenta menos de 50 células deberá solicitar la prueba a partir de carga viral.", "¡Alerta!");
        //        return false;
        //    }
        //}
        //var myDate = new Date();
        //var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
        //var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
        //var anio = myDate.getFullYear();
        var fechaHoy = ObtenerFechaHoy();

        if (idCriterio == '3') {
            var ResultadoCD4 = $('#ResultadoCD4').val();
            var FechaResultadoCD4 = $('#FechaResultadoCD4').val();
            if (ResultadoCD4 < 50) {
                jAlert("El CD4 debe ser ≥50 para solicitar la prueba de Tropismo a partir de sangre total. Si el paciente presenta menos de 50 células deberá solicitar la prueba a partir de carga viral.", "Alerta");
                return false;
            }
            if (ResultadoCD4 == '' || ResultadoCD4 == undefined || ResultadoCD4 == null) {
                jAlert("El paciente no cuenta con un resultado de CD4", "Alerta");
                return false;
            }
            var dFechas = restaFechas(FechaResultadoCD4, fechaHoy);
            if (dFechas > 30) {
                jAlert("La fecha del ultimo CD4 es mayor a 30 días", "Alerta");
                return false;
            }
            //else if (dFechas > 90) {
            //    jAlert("El tiempo entre la última CV o CD4, y la solicitud de genotipificación debe ser menor a 3 meses. Se debe solicitar nueva CV o CD4, si el paciente tiene buena adherencia", "Alerta");
            //    return false;
            //}
        }
        //else {
        //    jAlert("Debe indicar el tipo de modalidad", "¡Alerta!");
        //    return false;
        //}

        var tipoSolicitud = $('#tipoSolicitud').val();
        if (tipoSolicitud == 2) {
            jAlert("La solicitud para el examen de Tropismo se realizó satisfactoriamente", "Alerta");
        }
        else {
            jAlert("La solicitud para el examen de HLA B*5701 se realizó satisfactoriamente", "Alerta");
        }
        $("#btnEnviarTropismo").css("display", "none");

    });
});

function ValidarSolicitudExamenMasivo() {
    debugger;
    var data = [];
    $('#estadoConforme input:checked').each(function () {
        data.push($(this).attr('name'));
    });
    $('#estadoNoConforme input:checked').each(function () {
        data.push($(this).attr('name'));
    });

    if (data.length == 0) {
        jAlert('Debe seleccionar alguna solicitud para validar.', 'Alerta');
        return false;
    }
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "SolicitudExamen/ValidarSolicitudExamenMasivo",
        data: {
            listaSolicitud: data
        },
        success: function (resul) {
            debugger;
            if (resul == 1) {
                jAlert("Solicitud de usuario enviado exitósamente", "¡Alerta!", function () {
                    location.reload(true);
                });
            }
            else {
                jAlert('No se validaron ninguna solicitud','Alerta');
            }
        }
    });

}

function HistorialPacienteVIH(idPaciente) {
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "SolicitudExamen/ConsultaHistorialPacienteVIH",
        data: {
            idPaciente: idPaciente
        },
        success: function (result) {
            var lista = [];
            var resultado = [];
            var contenido = "";
            if (result.length > 0) {
                lista = result.split('$');
                contenido += "<h3 class='text - primary'>Historial de Exámenes del Paciente</h3>";
                contenido += "<br/><table id='dtResultado' class='table - responsive'><thead><tr><th>Nro Oficio</th><th>Código Orden</th><th>Fecha Obtención</th><th>Examen</th>";
                contenido += "<th>Componente</th><th>Resultado</th><th>Fecha Publicacion Resultado</th><th>EESS-Origen</th><th>EESS-Destino</th></tr></thead>";
                for (var i = 0; i < lista.length; i++) {
                    resultado = lista[i].split('|');
                    contenido += "<tr><td>" + resultado[0] + "</td><td>" + resultado[1] + "</td><td>" + resultado[2] + "</td><td>" + resultado[3] + "</td><td>" + resultado[4] + "</td>";
                    contenido += "<td>" + resultado[5] + "</td><td>" + resultado[6] + "</td><td>" + resultado[7] + "</td><td>" + resultado[8] + "</td></tr>";
                }
                contenido += "</table>";
            } else {
                contenido += "<h3 class='text - primary'>Historial de Exámenes del Paciente</h3>";
                contenido += "<div class='alert alert - danger'>No se encontraron resultados</div>";
            }

            $("#HistorialVIH").html(contenido);

        }
    });
}

function ValidaDatosExamen(idPaciente, tipo) {
    var examen = '';
    switch (tipo) {
        case '1':
            examen = 'Genotipificación';
            break;
        case '2':
            examen = 'Tropismo';
            break;
        default:
            examen = 'HLA B*5701';
    }
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "SolicitudExamen/ValidaResultadoVih",
        data: {
            idPaciente: idPaciente
        },
        success: function (valor) {
            debugger;
            if (valor == '1') {
                window.location.href = 'SolicitudExamen/SolicitudExamenVih?idPaciente=' + idPaciente + '&tipoSolicitud=' + tipo;
                return false;
            }
            else {
                jAlert('Los resultados de Carga Viral o CD4 no cumplen los requisitos para generar una solicitud de '+ examen + '. Revise el historial del paciente');
            }
        }
    });
}

function ShowInformacionNetLabv1(NroDocumento) {
    debugger;
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "Paciente/ShowInformacionNetLabv1",
        data: { page: 2, NroDocumento: NroDocumento, CodigoMuestra: '' },
        success: function (result) {
            $('#HisNetLab1').html(result);
            $('.dataTables_length').addClass('bs-select');
        }
    });
    console.log("entro");

    return false;
}

function ObtenerFechaHoy() {
    var myDate = new Date();
    var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
    var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
    var anio = myDate.getFullYear();
    return dia + '/' + mes + '/' + anio;
}

function restaFechas(f1, f2) {
    var aFecha1 = f1.split('/');
    var aFecha2 = f2.split('/');
    var fFecha1 = Date.UTC(aFecha1[2], aFecha1[1] - 1, aFecha1[0]);
    var fFecha2 = Date.UTC(aFecha2[2], aFecha2[1] - 1, aFecha2[0]);
    var dif = fFecha2 - fFecha1;
    var dias = Math.floor(dif / (1000 * 60 * 60 * 24));
    return dias;
}

function validaDatos(id) {
    var datojson = $('#validarDatos').val();
    var validaDatos = JSON.parse(datojson);

    var datoExamen = $('#datosSolicitudExamen').val();
    var objDatoExamen = JSON.parse(datoExamen);

    var listaValidaDatos = validaDatos.filter(x => x.idCriterio == id);
    var mensaje = '';

    debugger;
    switch (id) {
        case "1":
        case "6":
            var lstExamen = objDatoExamen.filter(x => x.tipoExamenVih == 1);

            if (lstExamen.length > 0) {

                var FechaInicioTar = $('#FechaInicioTar').val();
                if (id == 1) {
                    if (FechaInicioTar.length == 0) {
                        mensaje += "La ingreso de la fecha de inicio TAR es obligatorio." + "\n";
                    }
                    if (FechaInicioTar.length < 10 && FechaInicioTar.length > 0) {
                        mensaje += "El formato de la fecha de inicio TAR es incorrecto." + "\n";
                    }
                }
                
                lstExamen = lstExamen[0];
                for (var j = 0; j < listaValidaDatos.length; j++) {
                    if (listaValidaDatos[j].tipoDato == 'resultado') {

                        var resultado = (lstExamen.resultado!='')?parseInt(lstExamen.resultado.replace(/[<,>' 'A-Z/-]/gi, ''), 10):'';
                        var valorDato = parseInt(listaValidaDatos[j].valorDato, 10);

                        if (listaValidaDatos[j].tipoOperador == 'menor') {
                            if (resultado < valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                        else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                            if (resultado > valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                        else {
                            if (resultado == valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                    }
                    else {
                        //if (listaValidaDatos[j].tipoOperador == 'menor') {
                        //    if (restaFechas(lstExamen.fechaResultado, ObtenerFechaHoy()) < listaValidaDatos[j].valorDato) {
                        //        mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                        //    }
                        //} else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                        //    if (restaFechas(lstExamen.fechaResultado, ObtenerFechaHoy()) > listaValidaDatos[j].valorDato) {
                        //        mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                        //    }
                        //}
                        //else {
                        //    if (restaFechas(lstExamen.fechaResultado, ObtenerFechaHoy()) == listaValidaDatos[j].valorDato) {
                        //        mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                        //    }
                        //}

                        if (listaValidaDatos[j].tipoOperador == 'menor') {
                            if (restaFechas(FechaInicioTar, lstExamen.fechaResultado) < listaValidaDatos[j].valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        } else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                            if (restaFechas(FechaInicioTar, lstExamen.fechaResultado) > listaValidaDatos[j].valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                        else {
                            if (restaFechas(FechaInicioTar, lstExamen.fechaResultado) == listaValidaDatos[j].valorDato) {
                                mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                    }
                }               
            }
            else
            {
                mensaje = 'No cumple con requisitos para la generar la solicitud.'
            }
            break;
        case "2":
            var lstExamen = objDatoExamen.filter(x => x.tipoExamenVih == 1);

            if (lstExamen.length > 1) {
                lstExamen = lstExamen.slice(0, 2);

                for (var i = 0; i < lstExamen.length; i++) {
                    for (var j = 0; j < listaValidaDatos.length; j++) {

                        var resultado = (lstExamen[i].resultado != '')?parseInt(lstExamen[i].resultado.replace(/[<,>' 'A-Z/-]/gi, ''), 10):'';
                        var valorDato = parseInt(listaValidaDatos[j].valorDato, 10);

                        if (listaValidaDatos[j].tipoDato == 'resultado') {
                            if (listaValidaDatos[j].tipoOperador == 'menor') {
                                if (resultado < valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            } else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                                if (resultado > valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            }
                            else {
                                if (resultado == valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            }
                        }
                    }
                }
                if (restaFechas(lstExamen[1].fechaResultado, lstExamen[0].fechaResultado) <= 28) {
                    mensaje += listaValidaDatos[3].mensaje + "\n";
                }
                if (restaFechas(lstExamen[1].fechaResultado, lstExamen[0].fechaResultado) >= 180) {
                    mensaje += listaValidaDatos[3].mensaje + "\n";
                }
                if (restaFechas(lstExamen[0].fechaResultado, ObtenerFechaHoy()) > 90) {
                    mensaje += listaValidaDatos[2].mensaje + "\n";
                }
            }
            else
            {
                mensaje = 'No cumple con requisitos de dos mediciones para la generar la solicitud.'
            }
            break;
        case "3":
            var lstExamen = objDatoExamen.filter(x => x.tipoExamenVih == 1);

            if (lstExamen.length > 1) {
                lstExamen = lstExamen.slice(0, 2);

                for (var i = 0; i < lstExamen.length; i++) {
                    for (var j = 0; j < listaValidaDatos.length; j++) {
                        if (listaValidaDatos[j].tipoDato == 'resultado') {

                            var resultado = (lstExamen[i].resultado!= '')?parseInt(lstExamen[i].resultado.replace(/[<,>' 'A-Z/-]/gi, ''), 10):'';
                            var valorDato = parseInt(listaValidaDatos[j].valorDato, 10);

                            if (listaValidaDatos[j].tipoOperador == 'menor') {
                                if (resultado < valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            }
                            else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                                if (resultado > valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            }
                            else {
                                if (resultado == valorDato) {
                                    mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                                }
                            }
                        }
                        //else {
                        //    if (listaValidaDatos[j].tipoOperador == 'menor') {
                        //        if (restaFechas(lstExamen[i].fechaResultado, ObtenerFechaHoy()) < listaValidaDatos[j].valorDato) {
                        //            mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                        //        }
                        //    } else if (listaValidaDatos[j].tipoOperador == 'mayor') {
                        //        if (restaFechas(lstExamen[i].fechaResultado, ObtenerFechaHoy()) > listaValidaDatos[j].valorDato) {
                        //            mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                        //        }
                        //    }
                        //    else {
                        //        if (restaFechas(lstExamen[i].fechaResultado, ObtenerFechaHoy()) == listaValidaDatos[j].valorDato) {
                        //            mensaje += listaValidaDatos[j].mensaje + " para la muestra " + lstExamen[i].codigoMuestra + "\n";
                        //        }
                        //    }
                        //}
                    }
                }

                //var diferenciaFechas = restaFechas(lstExamen[1].fechaResultado, lstExamen[0].fechaResultado);
                //if (diferenciaFechas < 42 || diferenciaFechas > 56) {
                //    mensaje += listaValidaDatos[3].mensaje;
                //}

            }
            else {
                mensaje = 'No cumple con requisitos de dos mediciones para la generar la solicitud.'
            }
            break;
        case "7":
            debugger;
            for (var i = 0; i < listaValidaDatos.length; i++) {              

                var lstExamen = objDatoExamen.filter(x => x.tipoExamenVih == listaValidaDatos[i].tipoExamen); 
                if (lstExamen.length > 0) {

                    lstExamen = lstExamen[0];
                    var resultado = (lstExamen.resultado!= '')?parseInt(lstExamen.resultado.replace(/[<,>' 'A-Z/-]/gi, ''), 10):'';
                    var valorDato = parseInt(listaValidaDatos[i].valorDato, 10);

                    if (listaValidaDatos[i].tipoDato == 'resultado') {
                        if (listaValidaDatos[i].tipoOperador == 'menor') {
                            if (resultado < valorDato) {
                                mensaje += listaValidaDatos[i].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                        else if (listaValidaDatos[i].tipoOperador == 'mayor') {
                            if (resultado > valorDato) {
                                mensaje += listaValidaDatos[i].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                        else {
                            if (resultado == valorDato) {
                                mensaje += listaValidaDatos[i].mensaje + " para la muestra " + lstExamen.codigoMuestra + "\n";
                            }
                        }
                    }
                }
                //else {
                //    mensaje = 'No cumple con requisitos para la generar la solicitud.'
                //}
            }
            break;      
    }
    return mensaje;
}