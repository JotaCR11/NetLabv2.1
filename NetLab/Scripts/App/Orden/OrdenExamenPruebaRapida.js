var IdOrden = $("#idOrden").val();
var closeToChargeResultados = false;
var htmlToCharge = "";
var activeEdit;

var idOrdenSel = "";
var idExamenSel = "";

var lista = [];
var campos = [];
var camposPadre = [];
var camposHijos = [];
var idCombo;
var auxHtmlContent = '';
var camposIdordenexamen = '';
var camposIdOrdenResultadoAnalito = '';
var todosResultados = [];
var enableButtons = true;
var BoolFinalizar = false;

function mostrarConfirmacion() {
}

$("body #dialog-edit, body #IngresarResultados").on("click", ".irIngresarResultados", function (e) {
    e.preventDefault();
    var idOrden = $(this).attr('idorden');
    var idArea = $(this).attr('idarea');
    var idExamen = $(this).attr('idexamen');
    debugger;
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "ResultadosAnalisis/IngresarResultados",
        data: { id: idOrden, idArea: idArea, idExamen: idExamen },
        success: function (result) {
            htmlToCharge = result;
            closeToChargeResultados = true;
            $("#dialog-edit").closest(".ui-dialog").find(".ui-dialog-titlebar-close").click();
        }
    });

    return false;
});
function IngresarResultadoClick(idOrden, idOrdenExamen, idArea) {
    debugger;
    //$('#SeleccionarAP').modal('hide');
    $.ajax({
        type: "GET",
        cache: false,
        url: URL_BASE + "ResultadosAnalisis/IngresarResultados",
        data: { id: idOrden, idArea: idArea, idOrdenExamen: idOrdenExamen },
        success: function (result) {
            $('#DataIngrersarResultado').html(result);
            $("#lnkRegistrarResultados").show();
            $("#lnkFinalizarResultados").hide();
        },
        error: function (XMLHttpRequest, textStatus, errorThrown) {
            console.log(XMLHttpRequest);
        }
    });
}
function actualizarCabecera() {
    $.each($("input[name='resultados']:checked"), function () {
        var idOrdenExamen = $(this).val();
        $("select[id='" + idOrdenExamen + "']").attr("disabled", "disabled");
    });
}
function verDetalle() {
    debugger;
    document.getElementById("divDetalle").innerHTML = "";
    var selectedElements = [];

    var metodos = [];
    $.each(document.getElementsByClassName("metodoplataforma"), function (i, item) {
        metodos.push({ "Metodo": item.value });
    });

    if (metodos[0].Metodo == -1 ) {
        jAlert('Seleccione Metodo de procesamiento', 'Alerta!');
        $("#resultados").attr('checked', false);
        return false;
    }

    var idPlataforma = $('#ListaPlataforma').val();
    if (idPlataforma == -1) {
        jAlert('Seleccione Plataforma de procesamiento', 'Alerta!');
        $("#resultados").attr('checked', false);
        return false;
    }

    $.each($("input[name='resultados']:checked"), function () {
        selectedElements.push($(this).val());
    });
   
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "ResultadosAnalisis/ListarDetalle",
        data: JSON.stringify({ idOrdenExamen: selectedElements, idPlataforma: idPlataforma }),
        contentType: "application/json; charset=utf-8",
        success: function (data) {
            crearVista(data);
            mostrarOpciones();

            //if ($("name='metodo[]'").attr("disabled") == false) {
                //$("#lnkRegistrarResultados").show();
            //}

        }
    });
}
//***************************************************PASO 1
function getBool(val){ 
    var num = +val;
    return !isNaN(num) ? !!num : !!String(val).toLowerCase().replace(!!0,'');
}
function CargarDTresultado() {
    console.log("CargarDTresultado", "1234");
    $("#fechaResultado").setDatePickerWithMaxValue();
}
$(document).ready(function () {
    debugger;
    var esPruebaRapida = $("#esPruebaRapida").val();
    if (!isNaN(esPruebaRapida) || esPruebaRapida != undefined) {
        if (getBool(esPruebaRapida)) {
            //jConfirm('Existen exámenes categorizados como Prueba Rápida, ¿Desea Ingresar Resultados ahora?',
            //    'Registro Prueba Rápida', function (r) {
            //        debugger;
            //        if (r) {
                        
            //        };
            //    });
            $.ajax({
                url: URL_BASE + "Orden/RecepcionEESSandRecepcionLab",
                cache: false,
                method: "POST",
                data: { idOrden: IdOrden },
                success: function (response) {
                    debugger;
                    var idOrdenExamen = response;
                    if (idOrdenExamen != null || idOrdenExamen != undefined) {
                        //$('#SeleccionarAP').modal('show');
                        $('#IngresarResultado').modal('show');
/*                        $('#IngresarResultado').modal({ backdrop: 'static', keyboard: false })*/
                        var idArea = -1;//PAra traer mas de un examen cambiar a -1
                        //SeleccionarAPClick(idOrdenExamen, 1);
                        IngresarResultadoClick(IdOrden, idOrdenExamen, idArea)
                    }
                },
            });
        }
    }

    //$("#btnElegir").click(function () {
    //    debugger;
    //    var _idusuario = $("#selUsuarios").val();
    //    if (_idusuario != null) {
    //        $.ajax({
    //            url: URL_BASE + "Orden/RecepcionEESSandRecepcionLab",
    //            cache: false,
    //            method: "POST",
    //            data: { idOrden: IdOrden, idUsuario: _idusuario },
    //            success: function (response) {
    //                var idOrdenExamen = response;
    //                if (idOrdenExamen != null || idOrdenExamen != undefined) {
    //                    $('#SeleccionarAP').modal('show');
    //                    SeleccionarAPClick(idOrdenExamen, _idusuario);
    //                }

    //            },
    //        });
    //    }
    //});

    $("body #dialog-edit, body #IngresarResultado").on("click", "#lnkRegistrarResultados", function (e) {
        e.preventDefault();
        var jsonvalues = [];
        var selectItemValues = [];
        var observaciones = [];
        var ValoresReferencia = [];
        var metodos = [];
        var val1 = 0;
        var val2 = 0;
        var res = 0;
        debugger;
        $.each(document.getElementsByClassName("classSelect"), function (i, item) {
            if (!item.value) {
                jAlert("Por favor, llene todos los resultados.", "Alerta!");
            } else {
                jsonvalues.push({ "Tipo": "combo", "Id": item.id, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
            }
        });

        $.each(document.getElementsByClassName("classCheckbox"), function (i, item) {
            if (item.checked) {
                jsonvalues.push({ "Tipo": "checkbox", "Id": item.dataset.optid, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
            }
            //else {
            //    jAlert("Por favor, llene todos los resultados.", "Alerta!");
            //}
        });

        $.each(document.getElementsByClassName("observacion"), function (i, item) {
            observaciones.push({ "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito, "ObservacionContent": item.value });
        });

        $.each(document.getElementsByClassName("ValorReferencia"), function (i, item) {
            ValoresReferencia.push({ "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito, "ValorReferenciaContent": item.value });
        });

        $.each(document.getElementsByClassName("metodoplataforma"), function (i, item) {
            //console.log("test: ", $("tr." + item.value));
            //console.log("item.id: ", item.id);
            //console.log($("select[data-ora='" + item.id + "']").val());
            metodos.push({ "IdOrdenResultadoAnalito": item.id, "Metodo": item.value, "Plataforma": $("select[data-ora='" + item.id + "']").val() });
        });

        $.each(document.getElementsByClassName("classInputtext"), function (i, item) {
            if (item.dataset.optid == 4036 || item.dataset.optid == 4043 || item.dataset.optid == 4040) {
                if (Number.isNaN(Number.parseFloat(item.value))) {
                    val1 = 0;
                }
                else {
                    val1 = parseFloat(item.value);
                }
            }
            if (item.dataset.optid == 4038 || item.dataset.optid == 4044 || item.dataset.optid == 4041) {
                if (Number.isNaN(Number.parseFloat(item.value))) {
                    val2 = 0;
                }
                else {
                    val2 = parseFloat(item.value);
                }
            }
            if (item.dataset.optid == 4046 || item.dataset.optid == 4045 || item.dataset.optid == 4047) {
                if (Number.isNaN(Number.parseFloat(val1))) {
                    val1 = 0;
                }
                if (Number.isNaN(Number.parseFloat(val2))) {
                    val2 = 0;
                }
                res = val1 / val2;

                jsonvalues.push({ "Tipo": "inputtext", "Id": item.dataset.optid, "Value": res.toString(), "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
            }
            else {
                jsonvalues.push({ "Tipo": "inputtext", "Id": item.dataset.optid, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
            }

        });

        $.each(document.getElementsByClassName("classInputnumber"), function (i, item) {
            if (item.value) {
                jsonvalues.push({ "Tipo": "inputnumber", "Id": item.dataset.optid, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
            } else {
                jAlert("Por favor, llene todos los resultados.", "Alerta!");
            }
        });

        $.each(document.getElementsByClassName("classInputdate"), function (i, item) {
            if (item.value) {
                if (item.className.indexOf("k-datepicker") < 0) {
                    jsonvalues.push({ "Tipo": "inputdate", "Id": item.dataset.optid, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
                }
            } else {
                jAlert("Por favor, llene todos los resultados.", "Alerta!");
            }
        });

        $.each(document.getElementsByClassName("classTextarea"), function (i, item) {
            jsonvalues.push({ "Tipo": "textarea", "Id": item.dataset.optid, "Value": item.value, "AnalitoId": item.dataset.analitoid, "IdOrdenExamen": item.dataset.idordenexamen, "IdOrdenResultadoAnalito": item.dataset.idordenresultadoanalito });
        });

        document.getElementById("jsonvalues").value = JSON.stringify(jsonvalues);
        document.getElementById("observacionesjsonvalues").value = JSON.stringify(observaciones);
        document.getElementById("metodosjsonvalues").value = JSON.stringify(metodos);
        document.getElementById("valoresReferenciajsonvalues").value = JSON.stringify(ValoresReferencia);
        console.log(observaciones);

        var ok = false;

        $.each($("input[name='resultados']:checked"), function () {
            ok = true;
        });

        if (ok) {
            $(".resultadoAnalito").each(function () {
                if ($(this)[0].className.indexOf("k-datepicker") < 0) {
                    var valorRes = $(this).val(); 
                    if (valorRes.length === 0) {
                        ok = false;
                    }
                }
            });
            if (ok) {
                $("#formRegistroResultados").submit();
                debugger;
                var selectedElements = [];

                $.each($("input[name='resultados']:checked"), function () {
                    selectedElements.push($(this).val());
                });

                if (selectedElements.length > 0) {
                    $.ajax({
                        type: "POST",
                        cache: false,
                        url: URL_BASE + "ResultadosAnalisis/Finalizar",
                        data: JSON.stringify(selectedElements),
                        contentType: "application/json; charset=utf-8",
                        success: function () {
                            actualizarCabecera();
                            //verDetalle();
                            jAlert("Los resultados se han registrado y finalizado satisfactoriamante.", "Aviso", function () {
                                $.ajax({
                                    type: "POST",
                                    cache: false,
                                    url: URL_BASE + "ValidacionResultados/UpdatePruebaRapida",
                                    data: JSON.stringify(selectedElements),
                                    contentType: "application/json; charset=utf-8",
                                    success: function (resultLab) {
                                        console.log(resultLab);
                                        console.log(selectedElements);
                                        //Impresión de resultados.
                                        if (selectedElements.length > 0) {
                                            //$("#CerrarPopUpIngresoResultados").click();
                                            $(window).attr('location', URL_BASE + "ReporteResultados/ImprimirResultadosPruebaRapida?idOrden=" + IdOrden + "&idLaboratorio=" + resultLab +
                                            "&idexamen=" + selectedElements);
                                            $('#IngresarResultado').modal('hide');
                                        }
                                    },

                                    failure: function () {
                                        ok = false;
                                        return false;
                                    }
                                });
                            });
                        }
                    });
                }
            } else {
                jAlert("Por favor, llene todos los resultados.", "Alerta!");
            }
        } else {
            jAlert("Por favor, seleccione al menos un examen.", "Alerta!");
        }


    });

    $("body").on("submit", "#formRegistroResultados", function (e) {
        e.preventDefault();
        debugger;
        $.ajax({
            type: "POST",
            cache: false,
            url: $(this).attr("action"),
            data: $(this).serialize(),
            success: function () {
                if (!BoolFinalizar) {
                    jAlert("Los resultados se registraron satisfactoriamente.", "Registro Correcto", function () {
                        //$('#IngresarResultado').modal('show');                                   
                    });
                }
            }
        });
    });
    //$("body").on("submit", "#formRegistroResultados", function (e) {
    //    e.preventDefault();

    //    $.ajax({
    //        type: "POST",
    //        cache: false,
    //        url: $(this).attr("action"),
    //        data: $(this).serialize(),
    //        success: function () {
    //            //Finalizar Registro
    //            var selectedElements = [];

    //            $.each($("input[name='resultados']:checked"), function () {
    //                selectedElements.push($(this).val());
    //            });

    //            if (selectedElements.length > 0) {
    //                $.ajax({
    //                    type: "POST",
    //                    cache: false,
    //                    url: URL_BASE + "ResultadosAnalisis/Finalizar",
    //                    data: JSON.stringify(selectedElements),
    //                    contentType: "application/json; charset=utf-8",
    //                    success: function () {
    //                        actualizarCabecera();
    //                        verDetalle();

                            //jAlert("Los resultados se han registrado y finalizado satisfactoriamante.", "Aviso", function () {
                            //    $.ajax({
                            //        type: "POST",
                            //        cache: false,
                            //        url: URL_BASE + "ValidacionResultados/UpdatePruebaRapida",
                            //        data: JSON.stringify(selectedElements),
                            //        contentType: "application/json; charset=utf-8",
                            //        success: function (resultLab) {
                            //            //Impresión de resultados. 
                            //            if (selectedElements.length > 0) {
                            //                //$("#CerrarPopUpIngresoResultados").click();
                            //                //$(window).attr('location', URL_BASE + "ReporteResultados/ImprimirResultadosPruebaRapida?idOrden=" + IdOrden + "&idLaboratorio=" + resultLab +
                            //                //"&idexamen=" + selectedElements);
                            //                $('#IngresarResultado').modal('show');
                            //            }
                            //        },
                                    
                            //        failure: function () {
                            //            ok = false;
                            //            return false;
                            //        }
                            //    });
                            //});
    //                    }
    //                });
    //            };
    //        }
    //    });
    //});
    //$("#dialog-edit").on("click", "#CerrarPopUp", function () {
    //    $(this).closest(".ui-dialog").find(".ui-dialog-titlebar-close").click();
    //});

    //$("#dialog-edit").on("click", "#CerrarPopUpIngresoResultados", function () {
    //    $(this).closest(".ui-dialog").find(".ui-dialog-titlebar-close").click();
    //});   
});
//VerDetalle Resultados Seleccionados
//Autor : Juan Muga
//Fecha Creacion: 21/08/2018
//Descripcion: Carga y muestra la vista para la visualizacion del ingreso de resultados
function crearVista(rpta) {
    enableButtons = $("#EnabledButton").val();
    lista = JSON.parse(rpta);
    debugger;
    var contenido = "";
    var fireChangeEvent = false;
    var fireCheckEvent = false;
    var objId = '';
    var objValue = '';
    var triggerObjs = [];
    var triggerDatepicker = false;
    var triggernumber = false;
    var estatusObj = [];
    if (rpta != "") {
        pos = 0;
        var nRegistros = lista.length;
        contenido += "<table class='table'><thead><tr>";
        contenido += "<th class='rowExamen2'>";
        contenido += "Examen</th>";
        contenido += "<th class='rowExamen2'>Componente</th>";
        contenido += "<th class='rowExamen2'>Resultado</th>";
        contenido += "<th class='rowExamen2'>Observaciones</th>";
        contenido += "<th class='rowExamen2'>Unidad</th>";
        contenido += "<th class='rowExamen2'>Valor Normal / Referencia</th>";
        contenido += "</tr></thead>";
        contenido += "<tbody>";
        for (var i = 0; i < nRegistros; i++) {
            todosResultados = lista[i]["Resultado"] ? JSON.parse(lista[i]["Resultado"]) : [];
            var iMetodos = lista[i]["Metodos"];
            var estatusE = lista[i]["estatusE"];
            estatusObj.push({ "Id": lista[i]["IdOrdenExamen"], "status": lista[i]["estatusE"] });
            if (iMetodos) {
                $.each(iMetodos, function (key, value) {
                    var itemCampos = campos.filter(v=> v.IdAnalitoOpcionResultado == value.IdAnalitoOpcionResultado && v.IdOrdenExamen == value.IdOrdenExamen && v.IdOrdenResultadoAnalito == value.IdOrdenResultadoAnalito);
                    if (itemCampos && itemCampos.length == 0) {
                        campos.push(value);
                    }
                });
            }

            camposIdordenexamen = lista[i]["IdOrdenExamen"];
            camposIdOrdenResultadoAnalito = lista[i]["IdOrdenResultadoAnalito"];
            contenido += "<tr class='rowResultados' id='" + lista[i]["IdOrdenExamen"] + "' data-idordenexamen='" + lista[i]["IdOrdenExamen"] + "'>";
            contenido += "<td>";
            contenido += lista[i]["Examen"];
            contenido += "</td>";
            contenido += "<td>";
            contenido += lista[i]["Analito"];
            contenido += "</td>";

            contenido += "<td>";
            var tipo = lista[i]["tipo"];
            if (tipo == 1 || tipo == 4) {
                var inputType = tipo == 1 ? "text" : "number";
                var valueInput = todosResultados.filter(v=> v.Id == lista[i]["IdOrdenResultadoAnalito"]);
                contenido += "<input type='" + inputType + "'  class='form-control resultadoAnalito classInput" + inputType + "' data-idordenexamen='";
                contenido += lista[i]["IdOrdenExamen"] + "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"] + "' data-optid='";
                contenido += lista[i]["IdOrdenResultadoAnalito"];
                console.log(lista[i]["IdOrdenResultadoAnalito"]);
                contenido += "' data-analitoid='";
                contenido += lista[i]["IdAnalito"];
                if (valueInput && valueInput.length > 0) {
                    contenido += "' value='";
                    contenido += valueInput[0].Value;
                }
                contenido += "' />";
                console.log(contenido);
                if (inputType == "number") {
                    triggernumber = true;
                }
            }
            if (tipo == 2) {
                triggerDatepicker = true;
                var dateValueInput = todosResultados.filter(v=> v.Id == lista[i]["IdOrdenResultadoAnalito"]);
                contenido += "<input type='text' class='form-control resultadoAnalito classInputdate' data-idordenexamen='";
                contenido += lista[i]["IdOrdenExamen"] + "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"] + "' data-optid='";
                contenido += lista[i]["IdOrdenResultadoAnalito"];
                contenido += "' data-analitoid='";
                contenido += lista[i]["IdAnalito"];
                if (dateValueInput && dateValueInput.length > 0) {
                    contenido += "' value='";
                    contenido += dateValueInput[0].Value;
                }
                contenido += "' />";
                //console.log("IdAnalitoTipoFecha");
                //console.log(lista[i]["IdAnalito"]);
                //console.log(lista[i]["IdOrdenResultadoAnalito"]);
                console.log(contenido);
            }
            debugger;
            if (tipo == 3) {
                var checkboxItems = campos.filter(v=> v.IdAnalitoOpcionParent.toString().trim() == lista[i]["IdAnalito"].trim().toUpperCase() && v.IdOrdenExamen == lista[i]["IdOrdenExamen"]);
                fireCheckEvent = true;
                checkboxItems.forEach(function (item) {
                    if (todosResultados.filter(v=> v.Id == item["IdAnalitoOpcionResultado"]) && todosResultados.filter(v=> v.Id == item["IdAnalitoOpcionResultado"]).length > 0) {
                        fireCheckEvent = true;
                        objId = lista[i]["IdAnalito"].trim().toUpperCase();
                        objValue = item["IdAnalitoOpcionResultado"];
                        triggerObjs.push({ "objId": objId, "objValue": objValue, "idordenresultadoanalito": lista[i]["IdOrdenResultadoAnalito"] });
                    }

                    contenido += "<input type='checkbox' name='chkbx" + item.IdAnalitoOpcionResultado + "' style='padding-left:5px;' class='form-control classCheckbox " + lista[i]["IdOrdenResultadoAnalito"] + "' data-optid='";
                    contenido += item.IdAnalitoOpcionResultado;
                    contenido += "' data-analitoid='";
                    contenido += item.IdAnalito;
                    contenido += "' data-idordenexamen='";
                    contenido += camposIdordenexamen + "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"];
                    contenido += "' id='" + lista[i]["IdAnalito"].trim().toUpperCase();
                    contenido += "'  />";
                    contenido += "<label>" + item.Glosa + "</label><br/>";
                });
            }
            if (tipo == 5) {
                var valueInput = todosResultados.filter(v=> v.Id == lista[i]["IdOrdenResultadoAnalito"]);
                contenido += "<textarea cols='10' rows='5' class='form-control resultadoAnalito classTextarea' data-idordenexamen='";
                contenido += lista[i]["IdOrdenExamen"] + "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"] + "' data-optid='";
                contenido += lista[i]["IdOrdenResultadoAnalito"];
                if (valueInput && valueInput.length > 0) {
                    contenido += "' value='";
                    contenido += valueInput[0].Value;
                }
                contenido += "'></textarea>";
            }
            if (tipo == 6) {
                contenido += "<select class='divPadre form-control resultadoAnalito classSelect " + lista[i]["IdOrdenResultadoAnalito"] + "' data-padre='1' id='";
                contenido += lista[i]["IdAnalito"].trim().toUpperCase();
                contenido += "' data-analitoid='";
                var comboidanalito = '';
                var camposPorExamen = campos.filter(v=> v.IdOrdenExamen == lista[i]["IdOrdenExamen"]);
                camposPorExamen.forEach(function (item) {
                    if (item["IdAnalitoOpcionParent"].trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase() && item.IdOrdenExamen == lista[i]["IdOrdenExamen"] && item.IdOrdenResultadoAnalito == lista[i]["IdOrdenResultadoAnalito"]) {
                        comboidanalito = item.IdAnalito;
                        return false;
                    }
                });
                contenido += comboidanalito;

                contenido += "' data-idordenexamen='";
                contenido += lista[i]["IdOrdenExamen"] + "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"];
                contenido += "'>";
                contenido += "<option value=''>Seleccione</option>";
                if (camposPorExamen.filter(x=> x.IdAnalitoOpcionParent.trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase()).length > 0) {
                    var firstelement = camposPorExamen.filter(x=> x.IdAnalitoOpcionParent.trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase());
                    fireChangeEvent = true;
                    triggerObjs.push({ "objId": lista[i]["IdAnalito"].trim().toUpperCase(), "objValue": firstelement[0]["IdAnalitoOpcionResultado"], "idordenresultadoanalito": lista[i]["IdOrdenResultadoAnalito"] });
                    //contenido += "<option value='";
                    //contenido += firstelement[0]["IdAnalitoOpcionResultado"];
                    //contenido += "' "
                    ////contenido += selectedItemOpcion;
                    //contenido += " >"
                    //contenido += firstelement[0]["Glosa"];
                    //contenido += "</option>";
                }
                camposPorExamen.forEach(function (item) {
                    if (item["IdAnalitoOpcionParent"].trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase() && item.IdOrdenExamen == lista[i]["IdOrdenExamen"] && item.IdOrdenResultadoAnalito == lista[i]["IdOrdenResultadoAnalito"]) {
                        var selectedItemOpcion = "";
                        if (todosResultados.filter(v=> v.Value == item["IdAnalitoOpcionResultado"]) && todosResultados.filter(v=> v.Value == item["IdAnalitoOpcionResultado"]).length > 0) {
                            fireChangeEvent = true;
                            objId = lista[i]["IdAnalito"].trim().toUpperCase();
                            objValue = item["IdAnalitoOpcionResultado"];
                            triggerObjs.push({ "objId": objId, "objValue": objValue, "idordenresultadoanalito": lista[i]["IdOrdenResultadoAnalito"] });
                        }

                        contenido += "<option value='";
                        contenido += item["IdAnalitoOpcionResultado"];
                        contenido += "' ";
                        contenido += selectedItemOpcion;

                        var firstelement = camposPorExamen.filter(x=> x.IdAnalitoOpcionParent.trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase());
                        if (firstelement[0]["IdAnalitoOpcionResultado"] == item["IdAnalitoOpcionResultado"]) {
                            contenido += " selected>";
                        } else {
                            contenido += " >";
                        }
                        contenido += item["Glosa"];
                        contenido += "</option>";
                        camposPadre.push(item);

                    } else {
                        camposHijos.push(item)
                    }
                });

                contenido += "</select>";
            }

            contenido += "</br>";
            contenido += "<div id='idOpciones'>";
            contenido += "</div>";
            campos.forEach(function (item) {
                if (item["IdAnalitoOpcionParent"].trim().toUpperCase() == lista[i]["IdAnalito"].trim().toUpperCase()) {
                    contenido += "<div id='" + camposIdordenexamen + "hijosde" + item["IdAnalitoOpcionResultado"] + "'></div>";
                }
            });
            contenido += "</td>";

            contenido += "<td>";
            contenido += "<input type='text' name='observacion[]' class='form-control input observacion' value= '";
            contenido += lista[i]["Observacion"] == '' ? "" : lista[i]["Observacion"];
            contenido += "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"] + "'></td>";
            contenido += "<td>";
            contenido += lista[i]["Unidad"];
            contenido += "</td>";
            contenido += "<td>";
            //contenido += lista[i]["ValorReferencia"];
            //contenido += "</td>";
            contenido += "<input type='text' name='ValorReferencia[]' class='form-control input ValorReferencia' value= '";
            contenido += lista[i]["ValorReferencia"] == '' ? "" : lista[i]["ValorReferencia"];
            contenido += "' data-idordenresultadoanalito='" + lista[i]["IdOrdenResultadoAnalito"] + "'";
            if (lista[i]["ActivoValorReferencia"] == '0') {
                contenido += " readonly";
            }
            contenido += "></td>";
            contenido += "</tr>";
            //}
        }
        contenido += "</tbody>";
        contenido += "</table>";
        contenido += "</br>"
    }

    document.getElementById("divDetalle").innerHTML = contenido;
    console.log("camposhijos: ", camposHijos);
    debugger;
    if (camposHijos.length > 0) {
        crearDetalles(camposPadre, camposHijos)
    }

    if (fireChangeEvent) {
        $.each(triggerObjs, function (key, item) {
            var selector = "#" + item.objId + ".classSelect." + item.idordenresultadoanalito;
            $(selector).val(item.objValue).change();
        });
    }

    if (fireCheckEvent) {
        $.each(triggerObjs, function (key, item) {
            var selector = "#" + item.objId + ".classCheckbox." + item.idordenresultadoanalito;
            console.log("firecheckEvent select:");
            console.log(selector);
            $(selector).val(item.objValue).click();
        });
    }

    var showdatepicker = false;
    $.each($("tr.rowResultados"), function (key, item) {
        var trIdOrdenExamen = item.dataset.idordenexamen;
        if (estatusObj.filter(v=> v.Id == trIdOrdenExamen) && estatusObj.filter(v=> v.Id == trIdOrdenExamen).length > 0) {
            var trToDisable = estatusObj.filter(v=> v.Id == trIdOrdenExamen && (v.status == 10 || v.status == 11));
            if (trToDisable && trToDisable.length > 0) {
                $(item).find('.classInputtext, .classInputnumber, .classInputdate, .classCheckbox, .classTextarea, .classSelect, .observacion').prop('disabled', "disabled");
            }
            else {
                showdatepicker = true;
            }
        }
    });

    if (showdatepicker) {
        if (triggerDatepicker) {
            $(".classInputdate").setDatePickerWithMaxValue();
        }
    }
}
//Autor : Juan Muga
//Fecha Creacion: 21/08/2018
//Descripcion: Carga y muestra todos los detalles por componente.
function crearDetalles(padres, hijos) {
    var canP = padres.length;
    var canH = hijos.length;
    var parents = [];
    var childs = [];

    for (var i = 0; i < canP; i++) {
        childs.push(padres[i].IdAnalitoOpcionResultado.toString().trim())
        for (var j = 0; j < canH; j++) {
            var parent = padres[i].IdAnalitoOpcionResultado.toString().trim();
            var hijo = hijos[j].IdAnalitoOpcionParent.trim();
            var tipo = hijos[j].Tipo;
            if (parent == hijo) {
                parents.push(hijos[j])
            }
        }
    }
}
//Autor : Juan Muga
//Fecha Creacion: 21/08/2018
//Descripcion: Carga y muestra todas las opciones configurados para un componente
function mostrarOpciones() {
    var controles = document.getElementsByName("resultado");
    var nControles = controles.length;
    var control = 0;
    for (var j = 0; j < nControles; j++) {
        control = controles[j];
        if (control.className == "form-control resultadoAnalito combo-padre") {
            control.onchange = function (selected) {
            }
        }
        if (control.className == "form-control resultadoAnalito combo-hijo") {
            control.onchange = function () {
                MostrarDetalleOpcionesHijos(control.value);
            }
        }
    }
}

function SeleccionarAPClick(idOrdenExamen, pr) {
    debugger;
    $.ajax({
        type: "GET",
        cache: false,
        url: URL_BASE + "ResultadosAnalisis/SeleccionarAP",
        data: { idOrdenExamen: idOrdenExamen, pr: pr },
        success: function (result) {
            $('#DataSeleccionarAP').html(result);
        },
        error: function (XMLHttpRequest, textStatus, errorThrown) {
            console.log(XMLHttpRequest);
        }
    });
}




$("body #dialog-edit, body #IngresarResultado").on("change", ".classSelect", function (test) {

    var IdOrdenExamen = $(this).closest('.rowResultados').data("idordenexamen");
    //var x = $(this).find("option[value=" + $(this).val() + "]").attr('selected', true);

    //if ($(this).val() == "") {
    var childelements = [];
    if ($(this).data("padre") && $(this).data("padre") == "1") {//padre
        childelements = $("[id*=" + IdOrdenExamen + "hijosde" + "]");
    }
    else {
        childelements = $(this).closest("#" + IdOrdenExamen + "hijosde" + $(this).attr("id")).find("[id*=" + IdOrdenExamen + "hijosde" + "]");
    }

    $.each(childelements, function (i, item) {
        item.innerHTML = "";
    });
    //}
    //else {
    $(this).find("option[value!=" + $(this).val() + "]").removeAttr('selected');
    $(this).find("option[value=" + $(this).val() + "]").attr('selected', true);
    var idOrdenResultadoAnalito = $(this).data("idordenresultadoanalito");
    var campoSeleccionado = campos.filter(v => v.IdAnalitoOpcionResultado.toString().trim() == $(this).val().trim() && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito)[0];
    //console.log(campoSeleccionado);
    //debugger;
    //var campoSeleccionado = campos.filter(v=> v.IdAnalitoOpcionResultado.toString().trim() == $(this).val().trim() && v. == $(this).data("idordenexamen"))[0];
    var campoPadre = campos.filter(v => v.IdAnalitoOpcionResultado.toString().trim() == campoSeleccionado.IdAnalitoOpcionResultado.toString().trim() && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito)[0];

    var todosloshijos = campos.filter(v => v.IdAnalitoOpcionParent.toString().trim() == campoPadre.IdAnalitoOpcionParent.toString().trim() && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito);

    $.each(todosloshijos, function (i, item) {
        if (item.IdAnalitoOpcionResultado.toString().trim() != campoSeleccionado.IdAnalitoOpcionResultado.toString().trim()) {
            var divId = "hijosde" + item.IdAnalitoOpcionResultado.toString().trim();
            divId = divId.trim();
            if (document.getElementById(divId)) {
                document.getElementById(divId).innerHTML = "";
            }
        }
    });

    CargarHijos(IdOrdenExamen, campoSeleccionado.IdAnalitoOpcionParent.trim(), campoSeleccionado.IdAnalitoOpcionResultado.toString().trim(),
        campoSeleccionado.Tipo, campoPadre.Glosa, campoPadre.Tipo,
        idOrdenResultadoAnalito);
    //}
});

$("body #dialog-edit, body #IngresarResultado").on("click", ".classCheckbox", function () {
    var IdOrdenExamen = $(this).closest('.rowResultados').data("idordenexamen");
    var idOrdenResultadoAnalito = $(this).data("idordenresultadoanalito");
    var campoSeleccionado = campos.filter(v => v.IdAnalitoOpcionResultado.toString().trim() == $(this).data('optid') && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito)[0];
    var campoPadre = campos.filter(v => v.IdAnalitoOpcionResultado.toString().trim() == campoSeleccionado.IdAnalitoOpcionResultado.toString().trim() && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito)[0];
    debugger;
    if ($(this).is(':checked')) {
        $(this).attr("checked", "checked");

        CargarHijos(IdOrdenExamen, campoSeleccionado.IdAnalitoOpcionParent.trim(), campoSeleccionado.IdAnalitoOpcionResultado.toString().trim(), campoSeleccionado.Tipo, campoPadre.Glosa, campoPadre.Tipo, idOrdenResultadoAnalito);
    } else {
        var divid = IdOrdenExamen + "hijosde" + campoSeleccionado.IdAnalitoOpcionResultado.toString().trim();
        divid = divid.trim();
        document.getElementById(divid).innerHTML = "";
    }
});

function CargarHijos(IdOrdenExamen, idPadre, id, tipo, glosaPadre, tipoPadre, idOrdenResultadoAnalito) {
    var seleccionadoHijos = campos.filter(v => v.IdAnalitoOpcionParent.toString().trim() == id && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito);

    var nRegistros = lista.length;
    var dato = [];
    for (var i = 0; i < nRegistros; i++) {
        if (lista[i]["Resultado"]) {
            var iitem = JSON.parse(lista[i]["Resultado"]);
            iitem.forEach(function (auxitem) {
                if (auxitem.IdOrdenExamen.toLowerCase() == IdOrdenExamen.toLowerCase()) {
                    dato.push(auxitem);
                }
            });
        }
    }
    var nuevoDivId = "hijosde" + id;
    nuevoDivId = nuevoDivId.trim();
    var fireChangeEvent = false;
    var selectedValues = [];
    var selectedIds = [];
    var contenidoHtml = "";
    var triggerDatepicker = false;
    contenidoHtml += "<div ";
    contenidoHtml += "id='contenedorHijos";
    contenidoHtml += id;
    contenidoHtml += "'>";
    //alert("cargas hijos");
    if (seleccionadoHijos.length > 0) {
        //if (tipo != 6) {//Para que no aparezca la glosa cuando la opcion es combo seleccion
        //    contenidoHtml += "<h5>" + glosaPadre + "</h5><br/>";
        //}
        contenidoHtml += "<div style='padding-left:20px;'>";
        if (tipo == 1 || tipo == 4) {
            var inputType = tipo == 1 ? "text" : "number";
            seleccionadoHijos.forEach(function (item) {
                var filteredItem = dato.filter(v => v.Id == item.IdAnalitoOpcionResultado && v.IdOrdenExamen.toLowerCase() == IdOrdenExamen.toLowerCase() && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito);
                if (filteredItem && filteredItem.length > 0) {
                    selectedValues.push({ "Id": filteredItem[0].Id, "Value": filteredItem[0].Value });
                }
                debugger;
                if (item.Glosa.trim().length > 0) {
                    contenidoHtml += "<label>" + item.Glosa + "</label><br/>";
                }
                //contenidoHtml += "<label>" + item.Glosa + "</label><br/>";
                contenidoHtml += "<input type='" + inputType + "' name='text" + item.IdAnalitoOpcionResultado + "' class='classInput" + inputType + "' data-optid='";
                contenidoHtml += item.IdAnalitoOpcionResultado;
                contenidoHtml += "' data-analitoid='";
                contenidoHtml += item.IdAnalito;
                contenidoHtml += "' data-idordenexamen='";
                contenidoHtml += IdOrdenExamen + "' data-idordenresultadoanalito='" + idOrdenResultadoAnalito;
                if (filteredItem && filteredItem.length > 0) {
                    contenidoHtml += "' value='";
                    contenidoHtml += filteredItem[0].Value;
                }
                contenidoHtml += "' /><br/>";
                contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            });
        }
        else if (tipo == 2) {
            triggerDatepicker = true;
            seleccionadoHijos.forEach(function (item) {
                var filteredItem = dato.filter(v => v.Id == item.IdAnalitoOpcionResultado.toString());
                if (filteredItem && filteredItem.length > 0) {
                    selectedValues.push({ "Id": filteredItem[0].Id, "Value": filteredItem[0].Value });
                }
                contenidoHtml += "<label>" + item.Glosa + "</label><br/>";
                contenidoHtml += "<input type='input' name='textboxdate" + item.IdAnalitoOpcionResultado + "' class='classInputdate' data-optid='";
                contenidoHtml += item.IdAnalitoOpcionResultado;
                contenidoHtml += "' data-analitoid='";
                contenidoHtml += item.IdAnalito;
                contenidoHtml += "' data-idordenexamen='";
                contenidoHtml += IdOrdenExamen + "' data-idordenresultadoanalito='" + idOrdenResultadoAnalito;
                if (filteredItem && filteredItem.length > 0) {
                    contenidoHtml += "' value='";
                    contenidoHtml += filteredItem[0].Value;
                }
                contenidoHtml += "' /><br/>";
                contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            });
        }
        else if (tipo == 3) {
            debugger;
            fireChangeEvent = true;
            seleccionadoHijos.forEach(function (item) {
                //var x = item.IdAnalitoOpcionResultado;
                if (dato.filter(v => v.Id == item.IdAnalitoOpcionResultado && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito) && dato.filter(v => v.Id == item.IdAnalitoOpcionResultado && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito).length > 0) {
                    fireChangeEvent = true;
                    selectedValues.push(item.IdAnalitoOpcionResultado);
                    //selectedValues.push({ "objId": id, "objValue": item.IdAnalitoOpcionResultado, "idordenresultadoanalito": idOrdenResultadoAnalito });
                }

                contenidoHtml += "<input type='checkbox' name='chkbx" + item.IdAnalitoOpcionResultado + "' style='padding-left:5px;' class='classCheckbox " + idOrdenResultadoAnalito + "' data-optid='";
                contenidoHtml += item.IdAnalitoOpcionResultado;
                contenidoHtml += "' data-analitoid='";
                contenidoHtml += item.IdAnalito;
                contenidoHtml += "' data-idordenexamen='";
                contenidoHtml += IdOrdenExamen + "' data-idordenresultadoanalito='" + idOrdenResultadoAnalito;
                contenidoHtml += "'  />";
                if (item.Glosa.trim().length > 0) {
                    contenidoHtml += "<label>" + item.Glosa + "</label><br/>";
                }

                //agregar el div de los hijos debajo por cada padre y no todos a la vez al final
                contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            });

            //seleccionadoHijos.forEach(function (item) {
            //    //contenidoHtml += "<div id='" + IdOrdenExamen + "chckbxcontenedorHijos" + item.IdAnalitoOpcionResultado + "'></div>";
            //    contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            //});
        }
        else if (tipo == 5) {
            seleccionadoHijos.forEach(function (item) {
                var filteredItem = dato.filter(v => v.Id == item.IdAnalitoOpcionResultado);
                if (filteredItem && filteredItem.length > 0) {
                    selectedValues.push({ "Id": filteredItem[0].Id, "Value": filteredItem[0].Value });
                }
                contenidoHtml += "<label>" + item.Glosa + "</label><br/>";
                contenidoHtml += "<textarea cols='10' rows='5' name='textbox" + item.IdAnalitoOpcionResultado + "' class='classTextarea' data-optid='";
                contenidoHtml += item.IdAnalitoOpcionResultado;
                contenidoHtml += "' data-analitoid='";
                contenidoHtml += item.IdAnalito;
                contenidoHtml += "' data-idordenexamen='";
                contenidoHtml += IdOrdenExamen + "' data-idordenresultadoanalito='" + idOrdenResultadoAnalito;
                if (filteredItem && filteredItem.length > 0) {
                    contenidoHtml += "' value='";
                    contenidoHtml += filteredItem[0].Value;
                }
                contenidoHtml += "' ></textarea><br/>";
                contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            });

        }
        else if (tipo == 6) {
            contenidoHtml += "<select name='resultado' class='form-control resultadoAnalito classSelect " + idOrdenResultadoAnalito + "' id='";
            contenidoHtml += id;
            contenidoHtml += "' data-analitoid='";
            var comboidanalito = '';
            if (seleccionadoHijos.length > 0) {
                comboidanalito = seleccionadoHijos[0].IdAnalito;
            }
            contenidoHtml += comboidanalito;
            contenidoHtml += "' data-idordenexamen='";
            contenidoHtml += IdOrdenExamen + "' data-idordenresultadoanalito='" + idOrdenResultadoAnalito;
            contenidoHtml += "'>";
            contenidoHtml += "<option value=''>Seleccione</option>";
            if (seleccionadoHijos.length > 0) {
                fireChangeEvent = true;
                selectedValues.push({ "objId": id, "objValue": seleccionadoHijos[0].IdAnalitoOpcionResultado, "idordenresultadoanalito": idOrdenResultadoAnalito });
                //contenidoHtml += "<option value='";
                //contenidoHtml += seleccionadoHijos[0].IdAnalitoOpcionResultado;
                //contenidoHtml += "' selected>";
                //contenidoHtml += seleccionadoHijos[0].Glosa;
                //contenidoHtml += "</option>";
                //} else {
            }
            seleccionadoHijos.forEach(function (item) {
                if (dato.filter(v => v.Value == item.IdAnalitoOpcionResultado) && dato.filter(v => v.Value == item.IdAnalitoOpcionResultado).length > 0) {
                    fireChangeEvent = true;
                    selectedIds.push(id);
                    selectedValues.push({ "objId": id, "objValue": item.IdAnalitoOpcionResultado, "idordenresultadoanalito": idOrdenResultadoAnalito });
                }
                contenidoHtml += "<option value='";
                contenidoHtml += item.IdAnalitoOpcionResultado;
                if (seleccionadoHijos[0].IdAnalitoOpcionResultado == item.IdAnalitoOpcionResultado) {
                    contenidoHtml += "' selected>";
                } else {
                    contenidoHtml += "'>";
                }

                contenidoHtml += item.Glosa;
                contenidoHtml += "</option>";
            });
            //}
            contenidoHtml += "</select>";
            contenidoHtml += "</br>";
            seleccionadoHijos.forEach(function (item) {
                contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado + "'></div>";
            });
        }

        contenidoHtml += "</div>";
    } else {
        if ($("#" + idPadre).hasClass("divPadre")) {
            var childElementsPrincipal = campos.filter(v => v.IdAnalitoOpcionParent.toString().trim() == idPadre && v.IdOrdenExamen == IdOrdenExamen && v.IdOrdenResultadoAnalito == idOrdenResultadoAnalito);

            $.each(childElementsPrincipal, function (i, item) {
                $("#" + IdOrdenExamen + "hijosde" + item.IdAnalitoOpcionResultado)[0].innerHTML = "";
            });
        } else {
            var childelements = $("#" + IdOrdenExamen + "hijosde" + id).closest("#" + IdOrdenExamen + "hijosde" + idPadre).find("[id*=" + IdOrdenExamen + "hijosde" + "]");
            //Juan Muga prueba checkbox quita las demas opciones seleccionadas
            //$.each(childelements, function (i, item) {
            //    item.innerHTML = "";
            //});
        }
    }

    contenidoHtml += "</div>";
    //Revisar para que solo cargue el ultimo seleccionados
    //seleccionadoHijos.forEach(function (item) {
    //    contenidoHtml += "<div id='" + IdOrdenExamen + "hijosde";
    //    contenidoHtml += item.IdAnalitoOpcionResultado;
    //    contenidoHtml += "'></div>";
    //});

    var selectHijos = IdOrdenExamen + "hijosde" + id;

    document.getElementById(selectHijos).innerHTML = contenidoHtml;

    if (triggerDatepicker) {
        $(".classInputdate").setDefaultDatePicker();
    }

    if (fireChangeEvent) {
        if (tipo == 1 || tipo == 4) {
            var classname = tipo == 1 ? "classInputtext" : "classInputnumber";
            $.each(document.getElementsByClassName(classname), function (i, item) {
                var itemFiltered = selectedValues.filter(v => v.Id == item.dataset.optid);
                if (itemFiltered && itemFiltered.length > 0) {
                    $(this).val(itemFiltered[0].Value);
                }
            });
        }
        else if (tipo == 3) {
            var itemsParaClick = [];
            $.each(document.getElementsByClassName("classCheckbox " + idOrdenResultadoAnalito), function (i, item) {
                var itemFiltered = selectedValues.filter(v => v == item.dataset.optid && item.dataset.idordenresultadoanalito == idOrdenResultadoAnalito && item.dataset.idordenexamen == IdOrdenExamen);
                if (itemFiltered && itemFiltered.length > 0) {
                    itemsParaClick.push(item);
                    //$(item).trigger("click");
                }
            });
            if (itemsParaClick.length > 0) {
                $.each(itemsParaClick, function (i, item) {
                    $(item).trigger("click");
                });
            }
        }
        else if (tipo == 6) {
            $.each(selectedValues, function (key, item) {
                var selector = "#" + item.objId + ".classSelect." + idOrdenResultadoAnalito;
                $(selector).val(item.objValue).change();
            });
        }
    }
}


//
