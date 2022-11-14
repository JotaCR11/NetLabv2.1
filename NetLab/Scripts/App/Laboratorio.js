function editExistingHandler() {

    $(document).on("click", ".editDialog", function () {
        var url = $(this).attr("href");
        $("#dialog-edit").dialog({
            title: "Editar EESS/Laboratorio existente",
            autoOpen: false,
            resizable: false,
            height: 560,
            width: 600,
            show: { effect: "drop", direction: "up" },
            modal: true,
            draggable: true,
            open: function () {
                $(this).load(url);
                fileValidationHandler("logo", "divFileLogo");
                fileValidationHandler("sello", "divFileSello");
            },
            close: function () {
                $(this).dialog("close");
            }
        });

        $("#dialog-edit").dialog("open");
        return false;
    });
}





function openExistingHandler() {

    //$(document).on("click", ".openDialog", function () {
    //    var url = $(this).attr("href");
    //    $("#dialog-edit").dialog({
    //        title: "Crear EESS/LAB",
    //        autoOpen: false,
    //        resizable: false,
    //        height: 560,
    //        width: 600,
    //        show: { effect: "drop", direction: "up" },
    //        modal: true,
    //        draggable: true,
    //        open: function () {
    //            $(this).load(url, function () {
    //                agregarcombosPopup();
    //            });
    //            fileValidationHandler("logo", "divFileLogo");
    //            fileValidationHandler("sello", "divFileSello");
    //        },
    //        close: function () {
    //            $(this).dialog("close");
    //        }
    //    });

    //    $("#dialog-edit").dialog("open");
    //    return false;
    //});
    $(document).on("click", "#openDialog", function (e) {
        e.preventDefault();
        var url = $(this).attr("href");
        $("#dialog-edit").dialog({
            title: "Agregar Examenes",
            autoOpen: false,
            resizable: false,
            height: 'auto',
            width: 600,
            position: {
                my: "center top",
                at: ("center top++" + (window.innerHeight * .1)),
                collision: "none"
            },
            show: { effect: "drop", direction: "up" },
            modal: true,
            draggable: true,
            open: function () {
                $(this).load(url);
            },
            close: function () {
                $(this).dialog("close");
            }
        });

        $("#dialog-edit").dialog("open");
        return false;
    });
}

function agregarcombosPopup() {

    $("#selEstablecimiento").chosen({ placeholder_text_single: "----Todos----", no_results_text: "No existen coincidencias" });
    $("#seldisa").chosen({ placeholder_text_single: "----Todos----", no_results_text: "No existen coincidencias" });
    $("#selInstituciones").chosen({ placeholder_text_single: "----Todos----", no_results_text: "No existen coincidencias" });
    $("#selRed").chosen({ placeholder_text_single: "----Todos----", no_results_text: "No existen coincidencias" });
    $("#selmicrored").chosen({ placeholder_text_single: "----Todos----", no_results_text: "No existen coincidencias" });

    $('#btnEstablecimiento').click(function () {
        var selected = $('#selEstablecimiento').val();
        $('#hdnEstablecimiento').val(selected);

        selected = $('#selRed').val();
        $('#hdnRed').val(selected);

        selected = $('#seldisa').val();
        $('#hdnDisa').val(selected);

        selected = $('#selInstituciones').val();
        $('#hdnInstitucion').val(selected);

        selected = $('#selmicrored').val();
        $('#hdnMicroRed').val(selected);

        $('#hdnTipo').val('Establecimientos');

        $('#frmInstituciones').submit();
    });

    $('#selInstituciones').change(function () {

        var selected = $('#selInstituciones').val();
        $('#hdnInstitucion').val(selected);

        $('#hdnTipo').val('Instituciones');
        $('#frmInstituciones').submit();
    });

    $('#seldisa').change(function () {
        debugger;
        var selected = $('#seldisa').val();
        $('#hdnDisa').val(selected);

        selected = $('#selInstituciones').val();
        $('#hdnInstitucion').val(selected);

        $('#hdnTipo').val('Disa');
        $('#frmInstituciones').submit();
    });

    $('#selRed').change(function () {

        var selected = $('#selRed').val();
        $('#hdnRed').val(selected);

        selected = $('#seldisa').val();
        $('#hdnDisa').val(selected);

        selected = $('#selInstituciones').val();
        $('#hdnInstitucion').val(selected);

        $('#hdnTipo').val('Red');
        $('#frmInstituciones').submit();
    });

    $('#selmicrored').change(function () {

        var selected = $('#selRed').val();
        $('#hdnRed').val(selected);

        selected = $('#seldisa').val();
        $('#hdnDisa').val(selected);

        selected = $('#selInstituciones').val();
        $('#hdnInstitucion').val(selected);

        selected = $('#selmicrored').val();
        $('#hdnMicroRed').val(selected);

        $('#hdnTipo').val('MicroRed');
        $('#frmInstituciones').submit();
    });
}


function fileValidationHandler(fileId, classId) {
    
    $(document).on("change", "#"+ fileId, function () {
        validateFile(fileId, classId);
    });
}

function validateFile(fileId, classId) {
    var file = getNameFromPath($("#" + fileId).val());
    var flag;
    if (file != null) {
        var extension = file.substr((file.lastIndexOf(".") + 1));
        switch (extension) {
            case "png":
                flag = true;
                break;
            default:
                flag = false;
        }
    }
    if (flag === false) {
        $("." + classId + " > span").text("Solo se pueden subir imágenes con extensión .png");
        return false;
    }
    return true;
}

function getNameFromPath(strFilepath) {
    var objRe = new RegExp(/([^\/\\]+)$/);
    var strName = objRe.exec(strFilepath);

    if (strName == null) {
        return null;
    }
    else {
        return strName[0];
    }
}

function submitValidation() {
    return validateFile("Logo", "divFileLogo") && validateFile("Sello", "divFileSello");
}

function GrabarDatosEess() {
    debugger;
    var Establecimiento = new Object();
    Establecimiento.CodigoUnico = $('#CodigoUnico').val().trim();
    Establecimiento.Nombre = $('#Nombre').val().trim();
    Establecimiento.clasificacion = $('#Clasificacion').val().trim();
    var ActualDepartamento = $('#ActualDepartamento').val();
    var ActualProvincia = $('#ActualProvincia').val();
    var ActualDistrito = $('#ActualDistrito').val();
    Establecimiento.ubigeo = ActualDepartamento + ActualProvincia + ActualDistrito;
    Establecimiento.Direccion = $('#Direccion').val().trim();
    Establecimiento.CodigoInstitucion = $('#selInstituciones').val();
    Establecimiento.CodigoDisa = $('#seldisa').val();
    Establecimiento.CodigoRed = $('#selRed').val();
    Establecimiento.CodigoMicroRed = $('#selmicrored').val();
    Establecimiento.CodigoCategoria = $('#categoria').val();
    Establecimiento.Latitud = $('#latitud').val().trim();
    Establecimiento.Longitud = $('#longitud').val().trim();
    Establecimiento.IdLabIns = $('#idLaboratorio').val();
    Establecimiento.LogoRegional = $('#base64LogoRegional').val();
    Establecimiento.Logo = $('#base64Logo').val();
    Establecimiento.Sello = $('#base64Sello').val();
    var ok = true;
    var mensajeValidacion = "Por favor ingresar los siguientes campos: \n";
    if (Establecimiento.CodigoUnico.length < 8) {
        mensajeValidacion = mensajeValidacion + " - Código Renipress debe tener 8 dígitos."
        ok = false;
    }
    if (Establecimiento.Nombre == '' || Establecimiento.Nombre == undefined) {
        mensajeValidacion = mensajeValidacion + "\n - Código Renipress debe tener 8 dígitos."
        ok = false;
    }
    if (Establecimiento.clasificacion == '') {
        mensajeValidacion = mensajeValidacion + "\n - Ingrese la clasificación del EESS."
        ok = false;
    }
    if (Establecimiento.ubigeo.length < 6) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione correctamente el ubigeo."
        ok = false;
    }
    if (Establecimiento.CodigoInstitucion == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la institución del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoDisa == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la disa del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoRed == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la red del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoMicroRed == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la microred del EESS."
        ok = false;
    }

    if (ok) {
        //window.location = URL_BASE + "EESS/RegistrarEESS?establecimiento=" + Establecimiento;
        $.ajax({
            url: URL_BASE + "EESS/RegistrarEESS",
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({
                        CodigoUnico: Establecimiento.CodigoUnico,
                        Nombre: Establecimiento.Nombre,
                        clasificacion: Establecimiento.clasificacion,
                        ubigeo: Establecimiento.ubigeo,
                        Direccion: Establecimiento.Direccion,
                        CodigoInstitucion: Establecimiento.CodigoInstitucion,
                        CodigoDisa: Establecimiento.CodigoDisa,
                        CodigoRed: Establecimiento.CodigoRed,
                        CodigoMicroRed: Establecimiento.CodigoMicroRed,
                        CodigoCategoria: Establecimiento.CodigoCategoria,
                        Latitud: Establecimiento.Latitud,
                        Longitud: Establecimiento.Longitud,
                        IdLabIns: Establecimiento.IdLabIns,
                        LogoRegional: Establecimiento.LogoRegional,
                        Logo: Establecimiento.Logo,
                        Sello: Establecimiento.Sello
            }),
            success: function (response) {
                if (response == 2) {
                    jAlert("Se registró el establecimiento satisfactoriamente.", "¡Alerta!", function () {
                        location.reload(true);
                    });
                } else if (response == 1) {
                    jAlert("Hubo un error en el registro de los logos y/o sello del establecimiento.", "Error", function () {
                        location.reload(true);
                    });
                } else {
                    jAlert("No se pudo registrar el establecimiento, revise los datos.", "Error");
                }
            }
        });

    }
    else {
        jAlert(mensajeValidacion, 'Error');
    }
}
$(document).ready(function () {
    openExistingHandler();
   // editExistingHandler();
    $('#seldisa').change(function () {
        //debugger;
        //var _r
        //ed = document.getElementById("idred").value;
        $("#ddlRed").html($("#redinicial").html());
        $("#ddlmicrored").html($("#microredinicial").html());
        console.log("disa seleccionado: ", $("#seldisa").val());
        ObtenerRedes($("#seldisa").val());
        CambiarRed();
        //var hdnInstitucion = $('#selInstituciones').val();
        //var hdnDisa = $('#seldisa').val();
        //window.location = URL_BASE + "EESS/GetRed?idDisa=" + hdnDisa;
    });

    document.getElementById('LogoRegional').addEventListener('change', GetBase64LogoRegional, false);
    document.getElementById('Logo').addEventListener('change', GetBase64Logo, false);
    document.getElementById('Sello').addEventListener('change', GetBase64Sello, false);

    function GetBase64LogoRegional(evt) {
        debugger;
        var f = evt.target.files[0]; // FileList object
        var reader = new FileReader();
        // Closure to capture the file information.
        reader.onload = (function (theFile) {
            return function (e) {
                var binaryData = e.target.result;
                //Converting Binary Data to base 64
                var base64String = window.btoa(binaryData);
                //showing file converted to base64
                document.getElementById('base64LogoRegional').value = base64String;
                //alert('File converted to base64 successfuly!\nCheck in Textarea');
            };
        })(f);
        // Read in the image file as a data URL.
        reader.readAsBinaryString(f);
        //NameFile = f.name;
    }

    function GetBase64Logo(evt) {
        debugger;
        var f = evt.target.files[0]; // FileList object
        var reader = new FileReader();
        // Closure to capture the file information.
        reader.onload = (function (theFile) {
            return function (e) {
                var binaryData = e.target.result;
                //Converting Binary Data to base 64
                var base64String = window.btoa(binaryData);
                //showing file converted to base64
                document.getElementById('base64Logo').value = base64String;
                //alert('File converted to base64 successfuly!\nCheck in Textarea');
            };
        })(f);
        // Read in the image file as a data URL.
        reader.readAsBinaryString(f);
        //NameFile = f.name;
    }

    function GetBase64Sello(evt) {
        debugger;
        var f = evt.target.files[0]; // FileList object
        var reader = new FileReader();
        // Closure to capture the file information.
        reader.onload = (function (theFile) {
            return function (e) {
                var binaryData = e.target.result;
                //Converting Binary Data to base 64
                var base64String = window.btoa(binaryData);
                //showing file converted to base64
                document.getElementById('base64Sello').value = base64String;
                //alert('File converted to base64 successfuly!\nCheck in Textarea');
            };
        })(f);
        // Read in the image file as a data URL.
        reader.readAsBinaryString(f);
        //NameFile = f.name;
    }
});

function ObtenerRedes(iddisa) {
    $.ajax({
        url: URL_BASE + "EESS/ObtenerRedes",
        type: 'GET',
        contentType: 'application/json',
        data: { idDisa: iddisa },
        success: function (response) {
            $("#ddlred").html(response);
            CambiarRed();
        }
    });
}

function CambiarRed() {
    $("#selRed").change(function () {
        console.log("red seleccionado: ", $("#selRed").val());
        ObtenerMicroredes($("#selRed").val());
    });
}

function ObtenerMicroredes(idred) {
    $.ajax({
        url: URL_BASE + "EESS/ObtenerMicroredes",
        type: 'GET',
        contentType: 'application/json',
        data: { idDisa: $("#seldisa").val(), idRed: idred },
        success: function (response) {
            $("#ddlmicrored").html(response);
        }
    });
}

function EditarDatosEess(IdEstablecimiento) {
    var Establecimiento = new Object();
    Establecimiento.IdEstablecimiento = IdEstablecimiento;
    Establecimiento.CodigoUnico = $('#CodigoUnico').val().trim();
    Establecimiento.Nombre = $('#Nombre').val().trim();
    Establecimiento.clasificacion = $('#Clasificacion').val().trim();
    var ActualDepartamento = $('#ActualDepartamento').val();
    var ActualProvincia = $('#ActualProvincia').val();
    var ActualDistrito = $('#ActualDistrito').val();
    Establecimiento.ubigeo = ActualDepartamento + ActualProvincia + ActualDistrito;
    Establecimiento.Direccion = $('#Direccion').val().trim();
    Establecimiento.CodigoInstitucion = $('#selInstituciones').val();
    Establecimiento.CodigoDisa = $('#seldisa').val();
    Establecimiento.CodigoRed = $('#selRed').val();
    Establecimiento.CodigoMicroRed = $('#selmicrored').val();
    Establecimiento.CodigoCategoria = $('#categoria').val();
    Establecimiento.Latitud = $('#latitud').val().trim();
    Establecimiento.Longitud = $('#longitud').val().trim();
    Establecimiento.IdLabIns = $('#idLaboratorio').val();
    Establecimiento.LogoRegional = $('#base64LogoRegional').val();
    Establecimiento.Logo = $('#base64Logo').val();
    Establecimiento.Sello = $('#base64Sello').val();
    var _estado = $('input:checkbox[id=estado]:checked').val();
    Establecimiento.Estado = (_estado == undefined) ? "0" : "1";
    var ok = true;
    var mensajeValidacion = "Por favor ingresar los siguientes campos: \n";

    if (Establecimiento.clasificacion == '') {
        mensajeValidacion = mensajeValidacion + "\n - Ingrese la clasificación del EESS."
        ok = false;
    }
    if (Establecimiento.ubigeo.length < 6) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione correctamente el ubigeo."
        ok = false;
    }
    if (Establecimiento.CodigoInstitucion == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la institución del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoDisa == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la disa del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoRed == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la red del EESS."
        ok = false;
    }
    if (Establecimiento.CodigoMicroRed == -1) {
        mensajeValidacion = mensajeValidacion + "\n - Seleccione la microred del EESS."
        ok = false;
    }

    if (ok) {
        //window.location = URL_BASE + "EESS/RegistrarEESS?establecimiento=" + Establecimiento;
        $.ajax({
            url: URL_BASE + "EESS/EditarEESS",
            type: 'POST',
            contentType: 'application/json',
            data: JSON.stringify({
                IdEstablecimiento: Establecimiento.IdEstablecimiento,
                CodigoUnico: Establecimiento.CodigoUnico,
                Nombre: Establecimiento.Nombre,
                clasificacion: Establecimiento.clasificacion,
                ubigeo: Establecimiento.ubigeo,
                Direccion: Establecimiento.Direccion,
                CodigoInstitucion: Establecimiento.CodigoInstitucion,
                CodigoDisa: Establecimiento.CodigoDisa,
                CodigoRed: Establecimiento.CodigoRed,
                CodigoMicroRed: Establecimiento.CodigoMicroRed,
                CodigoCategoria: Establecimiento.CodigoCategoria,
                Latitud: Establecimiento.Latitud,
                Longitud: Establecimiento.Longitud,
                IdLabIns: Establecimiento.IdLabIns,
                LogoRegional: Establecimiento.LogoRegional,
                Logo: Establecimiento.Logo,
                Sello: Establecimiento.Sello,
                Estado: Establecimiento.Estado
            }),
            success: function (response) {
                if (response == 1) {
                    jAlert("Se editó el establecimiento satisfactoriamente.", "¡Alerta!", function () {
                        location.reload(true);
                    });
                } else {
                    jAlert("No se pudo editar el establecimiento, revise los datos.", "Error");
                }
            }
        });

    }
    else {
        jAlert(mensajeValidacion, 'Error');
    }
}

$('#dialog-edit').on('click', '#btnGuardarExamen', function (e) {
    $('#formAgregarExamen').submit();
});

$("body").on("submit", "#formAgregarExamen", function (e) {
    var ok = false;
    $('#ExamenSello tr')
        .each(function () {
            var checkboxElement = $(this).find('input[type="checkbox"]');

            if (checkboxElement != undefined && checkboxElement.length > 0) {
                var checkValue = checkboxElement[0].checked;


                if (checkValue) ok = true;
            }

        });
    alert($(this).serialize());
    if (ok) {
        $.ajax({
            type: "POST",
            cache: false,
            url: $(this).attr("action"),
            data: $(this).serialize(),
            success: function (response) {

                var $resp = $(response);

                $("#btnCerrar").removeClass("hidden");
                $("#btnCerrar").on("click", function () {
                    location.reload();
                    $("#dialog-edit").closest(".ui-dialog").find(".ui-dialog-titlebar-close").click();
                });

                jAlert("Examen(es) Asignados/Actualizados Satisfactoriamente ", "Aviso");
            }
        });

    } else {
        jAlert("Debe seleccionar un Exámen.", "Aviso");
    }

    e.preventDefault();
    return false;
});