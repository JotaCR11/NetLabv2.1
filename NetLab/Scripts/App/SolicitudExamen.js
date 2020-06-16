$(document).ready(function () {
    debugger;
    $("#divCargaViral").css("display", "none");
    $("#divCD4").css("display", "none");
    $(".criterio").click(function (evento) {
        var valor = $(this).val();
        if (valor == '2') {
            $("#divCargaViral").css("display", "block");
            $("#divCD4").css("display", "none");
        } else if (valor == '3') {
            $("#divCargaViral").css("display", "none");
            $("#divCD4").css("display", "block");
        } else {
            $("#divCargaViral").css("display", "none");
            $("#divCD4").css("display", "none");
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

    function imprSelec(nombre) {
        debugger;
        var ficha = document.getElementById(nombre);
        var ventimp = window.open(' ', 'popimpr');
        ventimp.document.write(ficha.innerHTML);
        ventimp.document.close();
        ventimp.print();
        ventimp.close();
    }

    restaFechas = function (f1, f2) {
        var aFecha1 = f1.split('/');
        var aFecha2 = f2.split('/');
        var fFecha1 = Date.UTC(aFecha1[2], aFecha1[1] - 1, aFecha1[0]);
        var fFecha2 = Date.UTC(aFecha2[2], aFecha2[1] - 1, aFecha2[0]);
        var dif = fFecha2 - fFecha1;
        var dias = Math.floor(dif / (1000 * 60 * 60 * 24));
        return dias;
    }

    $("#btnEnviarGeno").on("click", function () {
        debugger;
        //var criterio = $(':radio[name=rbCriterio]:checked').val();
        var resultado = $('#resultado').val();
        //var resulCv = resultado.replace(/[<,>.' 'A-Z/-]/gi, '');
        //if (resulCv < 1000) {
        //    jAlert("La carga viral debe ser mayor a 1000 copias para solicitar el examen de Genotipificación", "Alerta");
        //}
    });

    $("#btnEnviarTropismo").on("click", function () {
        debugger;
        var codigoOrden = $("#CodigoOrden").val();
        var idEstablecimiento = $("#idEstablecimiento").val();
        var idCriterio = $(':radio[name=rbCriterio]:checked').val();
        var idResultado = $(':input[name=resultado]:checked').val();

        if (idCriterio == "" || idCriterio == undefined) {
            jAlert("Debe elegir un criterio de uso para la solicitud de Tropismo", "¡Alerta!");
            return false;
        }

        var fechaTropismo = $("#datepickerfechaTropismo").val();
        if (fechaTropismo == "" || fechaTropismo == undefined) {
            jAlert("Debe ingresar fecha de solicitud de Tropismo", "¡Alerta!");
            return false;
        }
        var fechaObtencion = $("#datepickerfechaObtencion").val();
        if (fechaObtencion == "" || fechaObtencion == undefined) {
            jAlert("Debe ingresar fecha de obtención de Muestra", "¡Alerta!");
            return false;
        }

        if (idResultado == 'arn') {
            var fechacv = $("#FechaHoraEmisionCV").val();
            if (fechacv == "" || fechacv == undefined || fechacv == "No presenta") {
                jAlert("Solicitud no presenta fecha de resultado de la Carga Viral", "¡Alerta!");
                return false;
            }
            var resultadoCv = $("#resultadoCV").val().replace(/[<,>.' 'A-Z/-]/gi, '');
            if (resultadoCv < 1000) {
                jAlert("La CV debe ser ≥1000 para solicitar la prueba de Tropismo a partir de plasma.  Si el paciente presenta menos de 1000 copias, deberá solicitar la prueba a partir de ADN proviral", "¡Alerta!");
                return false;
            }
            var diascv = restaFechas(fechacv, fechaTropismo);
            if (diascv < 30) {
                jAlert("La fecha de solicitud de Tropismo debe ser mayor a 30 días con respecto a la fecha de la Carga Viral", "¡Alerta!");
                return false;
            } else if (diascv > 90) {
                alert("El tiempo entre la última CV y la solicitud de Tropismo debe ser menor a 3 meses. Se debe solicitar nueva CV si el paciente tiene buena adherencia", "¡Alerta!");
                return false;
            }
        }
        else if (idResultado == "adn") {
            var fechaCd4 = $("#FechaResultadoCD4").val();
            if (fechaCd4 == "" || fechaCd4 == undefined || fechaCd4 == "No presenta") {
                jAlert("Solicitud no presenta fecha de resultado de CD4", "¡Alerta!");
                return false;
            }

            var resultadoCD4 = $("#ResultadoCD4").val().replace(/[<,>.' 'A-Z/-]/gi, '');
            if (resultadoCv < 50) {
                jAlert("El CD4 debe ser ≥50 para solicitar la prueba de Tropismo a partir de sangre total.  Si el paciente presenta menos de 50 células deberá solicitar la prueba a partir de carga viral.", "¡Alerta!");
                return false;
            }
        }
        else {
            jAlert("Debe indicar el tipo de modalidad", "¡Alerta!");
            return false;
        }
        var datos = "?codigoOrden=" + codigoOrden + "&idEstablecimiento=" + idEstablecimiento + "&idCriterio=" + idCriterio + "&resultado=" + idResultado + "&fechaTropismo=" + fechaTropismo + "&fechaObtencion=" + fechaObtencion
        //$.ajax(
        //    {
        //        url: URL_BASE + "SolicitudExamen/InsertarDatosTropismo" + datos,
        //        cache: false,
        //        method: "GET"
        //    }).success(function (response) {
        //        if (response == 1) {
        //            jAlert("Solicitud para el Exámen de Tropismo fue enviada al Laboratorio de Micobacterias del INS", "Alerta!");
        //            //imprimirSolicitud();
        //        }
        //    });
    });
});
