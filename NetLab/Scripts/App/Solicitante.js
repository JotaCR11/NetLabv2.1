function agregarEventosPopupSolicitante() {
    $("#CodigoUnico").autocomplete({
        source: function (request, response) {
            $.ajax({
                url: "/Catalogo/GetEESS",
                type: "POST",
                dataType: "json",
                contentType: "application/json; charset=utf-8",
                data: "{ 'prefix': '" + request.term + "'}",
                success: function (data) {
                    response($.map(data, function (item) {
                        //
                        return { label: item.Nombre, value: item.IdEstablecimiento };
                    }))
                }
            })
        },
        select: function (e, i) {
            e.preventDefault();
            $("#hddDato").val(i.item.value);
            $("#CodigoUnico").val(i.item.label);
        },
        minLength: 1
    });
}
 
function createNewHandler() {
    $(document).on("click", "#openDialogSolicitante", function (e) {
        e.preventDefault();
        debugger;
        var url = $(this).attr("href");
        $("#dialog-open").dialog({
            title: "Nuevo Solicitante",
            autoOpen: false,
            resizable: false,
            height: 430,
            width: 680,
            position: {
                my: "center top",
                at: ("center top++" + (window.innerHeight * .2)),
                collision: "none"
            },
            show: { effect: "drop", direction: "up" },
            modal: true,
            draggable: true,
            open: function () {
                $(this).load(url, function () {
                    agregarEventosPopupSolicitante();
                });
            },
            close: function (event, ui) {
                $(this).dialog('close');
            }
        });

        $("#dialog-open").dialog("open");
        return false;
    });
}

function editNewHandler() {
    $(document).on("click", "#editDialog", function (e) {
        e.preventDefault();
        var url = $(this).attr("href");
        $("#dialog-edit").dialog({
            title: "Editar Solicitante",
            autoOpen: false,
            resizable: false,
            height: 430,
            width: 680,
            position: {
                my: "center top",
                at: ("center top++" + (window.innerHeight * .2)),
                collision: "none"
            },
            show: { effect: "drop", direction: "up" },
            modal: true,
            draggable: true,
            open: function () {
                $(this).load(url, function () {
                    agregarEventosPopupSolicitante();
                });
            },
            close: function () {
                $(this).dialog("close");
            }
        });
        $("#dialog-edit").dialog("open");
        return false;
    });
}

$(document).ready(function () {

    //$("#btnAgregarSolicitante").click(function () {
    //    debugger;
    //    var Dni = $("#Dni").val();
    //    var codigoColegio = $("#codigoColegio").val();
    //    var apellidoPaterno = $("#apellidoPaterno").val();
    //    var apellidoMaterno = $("#apellidoMaterno").val();
    //    var Nombre = $("#Nombres").val();
    //    var correo = $("#correo").val();
    //    var idProfesion = $("#cmbProfesion").val();
    //    var telefonoContacto = $("#telefono").val();
    //    var idEstablecimiento = $("#hddDato").val();
    //    var ok = true;
    //    var mensajeValidacion = "Por favor ingresar los siguientes campos: \n";

    //    if (apellidoPaterno == undefined || apellidoPaterno == "") {
    //        mensajeValidacion = mensajeValidacion + "\n- Apellido Paterno";
    //        ok = false;
    //    }

    //    if (apellidoMaterno == undefined || apellidoMaterno == "" ) {
    //        mensajeValidacion = mensajeValidacion + "\n- Apellido Materno";
    //        ok = false;
    //    }

    //    if (Nombre == undefined || Nombre == "" || Nombre == 0) {
    //        mensajeValidacion = mensajeValidacion + "\n- Nombre";
    //        ok = false;
    //    }
    //    if (idEstablecimiento == undefined || idEstablecimiento == "" || idEstablecimiento == 0) {
    //        mensajeValidacion = mensajeValidacion + "\n- Centro de trabajo";
    //        ok = false;
    //    }

    //    if (ok) {
    //        $.ajax(
    //            {
    //                url: URL_BASE + "Orden/AddSolicitante",
    //                type: "POST",
    //                data: JSON.stringify({
    //                    DNI: Dni, codigoColegio: codigoColegio, ApePat: apellidoPaterno, ApeMat: apellidoMaterno, Nombre: Nombre,
    //                    Correo: correo, profesion: idProfesion, laboratorio: idEstablecimiento, telefono: telefonoContacto
    //                }),
    //                contentType: "application/json; charset=utf-8",
    //                success: function (result) {
    //                    if (result == 0) {
    //                        jAlert("Se registró el Solicitante satisfactoriamente", "¡Alerta!", function () {
    //                            location.reload(true);
    //                        });
    //                    }
    //                    else {
    //                        jAlert("El Solicitante ya existe", "¡Alerta!")
    //                    }
    //                }
    //            }
    //        );
    //    }
    //});

    //$("#btnEditSolicitante").click(function () {
    //    debugger;
    //    id = $('#hdnIdSolicitante').val();
    //    dni = $('#Dni').val();
    //    codigoColegio = $("#CodigoUnico").val();
    //    ApePat = $('#apellidoPaterno').val();
    //    ApeMat = $('#apellidoMaterno').val();
    //    Nombre = $('#Nombres').val();
    //    Correo = $('#correo').val();
    //    telefono = $('#telefonoContacto').val();
    //    profesion = $('#cmbProfesion').val();
    //    idEstablecimiento = $('#hdnIdEstablecimiento').val();
    //    laboratorio = ($('#hddDato').val() == "") ? solicitante.idEstablecimiento : $('#hddDato').val();
    //    var chkActivo = $('input:checkbox[id=chkActivo]:checked').val();

    //    $.ajax({
    //        type: "POST",
    //        cache: false,
    //        url: URL_BASE + "Solicitante/UpdateSolicitante",
    //        data: {
    //            id: id, codigoColegio: codigoColegio, Nombre: Nombre, ApePat: ApePat, ApeMat: ApeMat,
    //            Correo: Correo, dni: dni, telefono: telefono, profesion: profesion,
    //            idEstablecimiento: idEstablecimiento, NewIdEstablecimiento: laboratorio.trim(), estado:chkActivo
    //        },
    //        success: function () {
    //            jAlert("Se editó el Solicitante satisfactoriamente", "¡Alerta!", function () {
    //                location.reload(true);
    //            });
    //        }
    //    });

    //    e.preventDefault();
    //    return false;
    //});

    //createNewHandler();
    //editNewHandler();

    

});

function AddSolicitante() {
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "Solicitante/ShowPopupSolicitante",
        success: function (result) {
            $('#DataAddSolicitante').html(result);
        }
    });
}

function BuscarSolicitante() {
    var CodigoColegio = $('#CodigoColegio').val();
    var ApePat = $('#ApePat').val();
    var ApeMat = $('#ApeMat').val();
    var Nombre = $('#Nombre').val();
    window.location = URL_BASE + "Solicitante/BuscarSolicitante?CodigoColegio=" + CodigoColegio + "&Nombre=" + Nombre + "&ApePat=" + ApePat + "&ApeMat=" + ApeMat;
}

function EditSolicitante(idSolicitante) {
    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "Solicitante/Edit",
        data: { idSolicitante: idSolicitante},
        success: function (result) {
            $('#DataEditSolicitante').html(result);
        }
    });
}

function ActualizarSolicitante() {
    debugger;
    var id = $('#hdnIdSolicitante').val();
    var dni = $('#Dni').val();
    var codigoColegio = $("#CodigoUnico").val();
    var ApePat = $('#apellidoPaterno').val();
    var ApeMat = $('#apellidoMaterno').val();
    var Nombre = $('#Nombres').val();
    var Correo = $('#correo').val();
    var telefono = $('#telefonoContacto').val();
    var profesion = $('#cmbProfesion').val();
    var idEstablecimiento = $('#hdnIdEstablecimiento').val();
    var laboratorio = ($('#hddDato').val() == "") ? idEstablecimiento : $('#hddDato').val();
    var chkActivo = $('input:checkbox[id=chkActivo]:checked').val();
    var estado = (chkActivo == 'true') ? 1 : 0;

    $.ajax({
        type: "POST",
        cache: false,
        url: URL_BASE + "Solicitante/UpdateSolicitante",
        data: {
            id: id, codigoColegio: codigoColegio, Nombre: Nombre, ApePat: ApePat, ApeMat: ApeMat,
            Correo: Correo, dni: dni, telefono: telefono, profesion: profesion,
            idEstablecimiento: idEstablecimiento, NewIdEstablecimiento: laboratorio.trim(), estado: estado
        },
        success: function () {
            jAlert("Se editó el Solicitante satisfactoriamente", "¡Alerta!", function () {
                location.reload(true);
            });
        }
    });
}

function AgregarSolicitante() {
    debugger;
    var Dni = $("#Dni").val();
    var codigoColegio = $("#codigoColegio").val();
    var apellidoPaterno = $("#apellidoPaterno").val();
    var apellidoMaterno = $("#apellidoMaterno").val();
    var Nombre = $("#Nombres").val();
    var correo = $("#correo").val();
    var idProfesion = $("#cmbProfesion").val();
    var telefonoContacto = $("#telefono").val();
    var idEstablecimiento = $("#hddDato").val();
    var ok = true;
    var mensajeValidacion = "Por favor ingresar los siguientes campos: \n";

    if (apellidoPaterno == undefined || apellidoPaterno == "") {
        mensajeValidacion = mensajeValidacion + "\n- Apellido Paterno";
        ok = false;
    }

    if (apellidoMaterno == undefined || apellidoMaterno == "") {
        mensajeValidacion = mensajeValidacion + "\n- Apellido Materno";
        ok = false;
    }

    if (Nombre == undefined || Nombre == "" || Nombre == 0) {
        mensajeValidacion = mensajeValidacion + "\n- Nombre";
        ok = false;
    }
    if (idEstablecimiento == undefined || idEstablecimiento == "" || idEstablecimiento == 0) {
        mensajeValidacion = mensajeValidacion + "\n- Centro de trabajo";
        ok = false;
    }

    if (ok) {
        $.ajax(
            {
                url: URL_BASE + "Solicitante/AgregarSolicitante",
                type: "POST",
                data: JSON.stringify({
                    codigoColegio: codigoColegio, Nombre: Nombre, ApePat: apellidoPaterno, ApeMat: apellidoMaterno,
                    Correo: correo, DNI: Dni, telefono: telefonoContacto, profesion: idProfesion, laboratorio: idEstablecimiento
                }),
                contentType: "application/json; charset=utf-8",
                success: function (result) {
                    if (result == 0) {
                        jAlert("Se registró el Solicitante satisfactoriamente", "¡Alerta!", function () {
                            location.reload(true);
                        });
                    }
                    else {
                        jAlert("El Solicitante ya existe", "¡Alerta!")
                    }
                }
            }
        );
    }
    else {
        jAlert(mensajeValidacion,'Alerta');
    }
}

function isNumberKey(evt) {
    var charCode = (evt.which) ? evt.which : event.keyCode
    if (charCode > 31 && (charCode < 48 || charCode > 57))
        return false;
    return true;
}

function validar(e) { // 1
    tecla = (document.all) ? e.keyCode : e.which; // 2
    if (tecla == 8) return true; // 3
    patron = /[A-Za-z\s]/; // 4
    te = String.fromCharCode(tecla); // 5
    return patron.test(te); // 6
}