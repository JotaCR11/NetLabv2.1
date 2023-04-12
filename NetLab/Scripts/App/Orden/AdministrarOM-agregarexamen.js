$(document).ready(function () {
    $.ajaxSetup({ cache: false });
    var idLaboratorio = "";
    $("#dialogEitarOM-open #idLaboratorio").ajaxChosen({
        dataType: "json",
        type: "POST",
        minTermLength: 3,
        afterTypeDelay: 300,
        cache: false,
        url: URL_BASE + "Orden/GetLaboratorios"
    }, {
        loadingImg: URL_BASE + "Content/images/loading.gif"
    }, {
        placeholder_text_single: "Seleccione el Laboratorio", no_results_text: "No existen coincidencias"
    }).change(function () {
        alert(5);
        alert($("#dialogEitarOM-open #idLaboratorio").val());
        idLaboratorio = $("#dialogEitarOM-open #idLaboratorio").val();
    });

    $(".btnShowPopupEditarEnfermedadExamen").on("click", function (e) {
        e.preventDefault();
        alert(0);
        var x = this.id;
        var url = $(this).attr("href") + "?idOrden=" + x;
        $("#dialogEitarOM-open").html("");
        $("#dialogEitarOM-open").dialog({
            title: "Agregar Examen",
            autoOpen: false,
            resizable: false,
            draggable: true,
            height: 350,
            width: 500,
            show: { effect: "drop", direction: "up" },
            modal: true,
            responsive: true,

            fluid: true,
            helper: 'clone',
            open: function () {
                $(this).load(url, function () {
                    alert(1);
                    //setTimeout(function () {
                        agregarEventosPopupEnfermedadExamen(x);
                    //}, 500);
                });
            },
            close: function (event, ui) {
                $(this).dialog('close');
            }
        });

        $("#dialogEitarOM-open").dialog("open");
        return false;
    });
});

function agregarEventosPopupEnfermedadExamen(x) {
    alert(2);
    alert(x);
    var paciente_genero = 3;
    var idEnfermedad = '';
    $("#idEnfermedad").ajaxChosen({
        dataType: "json",
        type: "POST",
        minTermLength: 3,
        afterTypeDelay: 300,
        cache: false,
        url: URL_BASE + "Orden/GetEnfermedadesAnalista?idOrden=" + x
    }, {
        loadingImg: URL_BASE + "Content/images/loading.gif"
    }, {
        placeholder_text_single: "Seleccione la Enfermedad", no_results_text: "No existen coincidencias"
    }).change(function () {
        alert(3);
        idEnfermedad = $("#idEnfermedad").val();
        $("#idExamen").ajaxChosen({
            dataType: "json",
            type: "POST",
            minTermLength: 3,
            afterTypeDelay: 300,
            cache: false,
            url: URL_BASE + "Orden/GetExamenesByTipoMuestra?idOrden=" + x + "&idEnfermedad=" + idEnfermedad
        }, {
            loadingImg: URL_BASE + "Content/images/loading.gif"
        }, {
            placeholder_text_single: "Seleccione el Examen", no_results_text: "No existen coincidencias"

        });
    });

    if (idEnfermedad == '') {
        idEnfermedad = $("#idEnfermedad").val();
    }
    //alert(idEnfermedad);

    //$("#dialogEitarOM-open #idLaboratorio").ajaxChosen({
    //    dataType: "json",
    //    type: "POST",
    //    minTermLength: 3,
    //    afterTypeDelay: 300,
    //    cache: false,
    //    url: URL_BASE + "Orden/GetLaboratorios"
    //}, {
    //    loadingImg: URL_BASE + "Content/images/loading.gif"
    //}, {
    //    placeholder_text_single: "Seleccione el Laboratorio", no_results_text: "No existen coincidencias"
    //}).change(function () {
    //    alert(5);
    //    alert($("#dialogEitarOM-open #idLaboratorio").val());
    //    idLaboratorio = $("#dialogEitarOM-open #idLaboratorio").val();
    //});

    $("#CodigoUnicoDestino").autocomplete({
        source: function (request, response) {
            $.ajax({
                url: URL_BASE + "Orden/GetLaboratoriosNew?prefix=" + request.term + "&ExamenVA=RomINS",
                type: "POST",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                success: function (data) {
                    response($.map(data, function (item) {
                        return { label: item.Nombre, value: item.IdEstablecimiento };
                    }))
                }
            })
        },
        select: function (e, i) {
            e.preventDefault();
            $("#idEstablecimientoDestino").val(i.item.value);
            $("#CodigoUnicoDestino").val(i.item.label);
            $("#NombreEESSDestino").val(i.item.label);
            //
            if (idEnfermedad.length > 0) {
                $("#idExamen").ajaxChosen({
                    dataType: "json",
                    type: "POST",
                    minTermLength: 3,
                    afterTypeDelay: 300,
                    cache: false,
                    url: URL_BASE + "Orden/GetExamenes?genero=" + paciente_genero + "&idenfermedad=" + idEnfermedad
                }, {
                    loadingImg: URL_BASE + "Content/images/loading.gif"
                }, {
                    placeholder_text_single: "Seleccione el Examen", no_results_text: "No existen coincidencias con el texto"
                });
            }
        },
        minLength: 2
    });
    $("#CodigoUnicoDestino").click(function () {
        $("#CodigoUnicoDestino").val("");
        $("#idEstablecimientoDestino").val("");
        $("#NombreEESSDestino").val("");
    });
    if (idEnfermedad.length > 0) {
        $("#idExamen").ajaxChosen({
            dataType: "json",
            type: "POST",
            minTermLength: 3,
            afterTypeDelay: 300,
            cache: false,
            url: URL_BASE + "Orden/GetExamenesByTipoMuestra?idOrden=" + x + "&idEnfermedad=" + idEnfermedad
        }, {
            loadingImg: URL_BASE + "Content/images/loading.gif"
        }, {
            placeholder_text_single: "Seleccione el Examen", no_results_text: "No existen coincidencias"

        });
    }

    $("#dvPopupExamen").on("change", "#idExamen", function () {
        var idExamen = "";
        $("#idExamen :selected").each(function (i, selected) {

            idExamen = idExamen + "idExamen=" + $(selected).val() + "&";
        });
        $.ajax({
            url: URL_BASE + "Orden/GetTiposMuestraByIdExamen?" + idExamen + "_=_",
            cache: false,
            method: "GET"
        }).done(function (msg) {
            $("#dvPopupTipoMuestra").html(msg);
            $("#idTipoMuestra").chosen({ placeholder_text_single: "Seleccione el Tipo de Muestra", no_results_text: "No existen coincidencias con el texto" });
        });
    });

    //ENFERMEDAD
    var idLaboratorio = $("#dialogEitarOM-open #idLaboratorioMuestra").val();

    $("#idExamen").chosen({
        placeholder_text_single: "Seleccione el Examen", no_results_text: "No existen coincidencias"
    });
    $("#idTipoMuestra").chosen({
        placeholder_text_single: "Seleccione el Tipo de Muestra", no_results_text: "No existen coincidencias"
    });


    //$("input.datepickerTelerik:text").setDefaultDatePicker();
    var myDate = new Date();
    myDate.setMinutes(myDate.getMinutes() + 10);

    var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
    var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
    var anio = myDate.getFullYear();
    var hora = (myDate.getHours() >= 10) ? myDate.getHours() : "0" + myDate.getHours();
    var minutos = (myDate.getMinutes() >= 10) ? myDate.getMinutes() : "0" + myDate.getMinutes();

    var myDateColecion = new Date();
    var horaColeccion = (myDateColecion.getHours() >= 10) ? myDateColecion.getHours() : "0" + myDateColecion.getHours();
    var minColeccion = (myDateColecion.getMinutes() >= 10) ? myDateColecion.getMinutes() : "0" + myDateColecion.getMinutes();

    $("#fechaColeccionPopup").val(dia + "/" + mes + "/" + anio);
    $("#horaColeccionPopup").timeEntry({
        show24Hours: true
    });
    $("#horaColeccionPopup").val(horaColeccion + ":" + minColeccion);

    $('#volumenNoPrecisaPopup').change(function () {
        if ($("#volumenNoPrecisaPopup").is(":checked")) {
            //$("#volumenPopup").prop('disabled', false);

            var numerictextbox = $("#volumenPopup").data("kendoNumericTextBox");
            numerictextbox.enable(false);

        }
        else {
            var numerictextbox = $("#volumenPopup").data("kendoNumericTextBox");
            numerictextbox.enable(true);
        }
    });
    $("#idEstablecimientoMuestra").val("1").trigger("liszt:updated");
    //Agregar Examen a la Orden 
    $("#btnAgregarExamen").on("click", function () {
        var idLaboratorio = $("#dialogEitarOM-open #idLaboratorio").val();
        var idEnfermedad = $("#idEnfermedad").val();
        var textEnfermedad = $("#idEnfermedad option:selected").text();
        var idExamen = $("#idExamen").val();
        var idTipoMuestra = $("#idTipoMuestra").val();
        var fechaColeccion = $("#fechaColeccionPopup").val();
        var horaColeccion = $("#horaColeccionPopup").val();
        var idMaterial = $("#idMaterial").val();
        var volumenNoPrecisaPopup = $("#volumenNoPrecisaPopup").is(':checked');
        var volumenPopup = $("#volumenPopup").val();
        var cantidadPopup = $("#cantidadPopup").val();
        var tipoMaterialPopup = $("#tipoMaterialPopup").val();

        // SOTERO BUSTAMANTE
        var idOrden = x;
        var idProyecto = $("#idProyecto").val();
        //Juan Muga
        //var fechaEnvio = $("#fechaEnvioPopup").val();
        //var horaEnvio = $("#horaEnvioPopup").val();
        var tipoRegistro = $("#tipoRegistro").val();

        if (idLaboratorio == undefined || idLaboratorio == "" || idLaboratorio == 0) {
            jAlert("Seleccione un Laboratorio.1", "Alerta!");
            return null;
        }
        else if (idEnfermedad == undefined || idEnfermedad == "" || idEnfermedad == 0) {
            jAlert("Seleccione una Enfermedad.", "Alerta!");
            return null;
        }
        else if (idExamen == undefined || idExamen == "" || idExamen == 0 || idExamen == "00000000-0000-0000-0000-000000000000") {
            jAlert("Seleccione un Examen.", "Alerta!");
            return null;
        }
        else if (idTipoMuestra == undefined || idTipoMuestra == "" || idTipoMuestra == 0) {
            jAlert("Seleccione un Tipo de Muestra.", "Alerta!");
            return null;
        }
        //Juan Muga
        //else if (idMaterial == undefined || idMaterial == "" || idMaterial == 0) {
        //    jAlert("Seleccione un Material.", "Alerta!");
        //    return null;
        //}
        else if (horaColeccion == "") {
            jAlert("Ingrese una hora de obtención válida.", "Alerta!");
            return null;
        }

        var iHourDate = horaColeccion.split(":");

        if (iHourDate.length != 2) {
            jAlert("Ingrese una hora de obtención válida.", "Alerta!");
            return null;
        }

        if ((fechaColeccion.length) === 0) {
            jAlert("Ingrese una fecha de obtención válida", "¡Alerta!");
            return null;
        }

        $("#dialogEitarOM-open").dialog("close");

        /*Agrega el examen*/
        var data = idOrden + '|' +
            idLaboratorio + "|" +
            idEnfermedad + "|" +
            idExamen + "|" +
            idTipoMuestra + "|" +   
            fechaColeccion + "|" +
            horaColeccion + "|" +
            idMaterial + "|" +
            Number(volumenNoPrecisaPopup) + "|" +
            volumenPopup + "|" +
            cantidadPopup + "|" +
            tipoMaterialPopup
        var datos = "?datos=" + data;

        $("#dialogEitarOM-open").dialog("close");
        /*Agrega el examen*/
        $.ajax(
            {
                url: URL_BASE + "Orden/AddExamenRomINS" + datos,
                cache: false,
                method: "GET"
            });
    });

    return false;
}
