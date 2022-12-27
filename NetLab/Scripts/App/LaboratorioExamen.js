function createNewHandler() {
    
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

function editExistingHandler() {

    $(document).on("click", ".editDialog", function () {

        var url = $(this).attr("href");

        $("#dialog-edit").dialog({
            title: "Editar Examen por Laboratorio",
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
                $(this).load(url, function () {
                    toggleTipoDato();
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

function confirmDeleteHandler() {
    
    $(document).on("click", ".confirmDialog", function () {

        var url = $(this).attr("href");
        $("#dialog-confirm").dialog({
            autoOpen: false,
            resizable: false,
            height: 170,
            width: 350,
            show: { effect: "drop", direction: "up" },
            modal: true,
            draggable: true,
            buttons: {
                "OK": function () {
                    $(this).dialog("close");
                    window.location = url;

                },
                "Cancelar": function () {
                    $(this).dialog("close");

                }
            }
        });
        $("#dialog-confirm").dialog("open");
        return false;
    });
}

$(document).ready(function () {

    createNewHandler();

    editExistingHandler();

    confirmDeleteHandler();

    document.getElementById('Sello').addEventListener('change', GetBase64Sello, false);
});


$('#dialog-edit').on('click', '#btnGuardarExamen', function (e) {
    var emision = $('#emision').val();
    var entrega = $('#entrega').val();
    var selectedElements = [];

    $.each($("input[name='examenes']:checked"), function () {
        selectedElements.push($(this).val());
    });
    if (selectedElements.length === 0) {
        jAlert("Debe seleccionar al menos un examen", "Aviso");
        return false;
    }
    if (emision == null || emision == 0) {
        jAlert("Debe indicar la cantidad de días para emitir un resultado", "Aviso");
        return false;
    }
    if (entrega == null || entrega == 0) {
        jAlert("Debe indicar la cantidad de días para entregar un resultado", "Aviso");
        return false;
    }
    $('#frmAgregarExamen').submit();
});

//$("body").on("submit", "#frmAgregarExamen", function (e) {
//    var emision = $('#emision').val();
//    var entrega = $('#entrega').val();
//    var selectedElements = [];

//    $.each($("input[name='examenes']:checked"), function () {
//        selectedElements.push($(this).val());
//    });
//    if (selectedElements.length === 0) {
//        jAlert("Debe seleccionar al menos un examen", "Aviso");
//        return false;
//    }
//    if (emision == null || emision == 0) {
//        jAlert("Debe indicar la cantidad de días para emitir un resultado", "Aviso");
//        return false;
//    }
//    if (entrega == null || entrega == 0) {
//        jAlert("Debe indicar la cantidad de días para entregar un resultado", "Aviso");
//        return false;
//    }

//    e.preventDefault();
//    return false;
//});

$("#chkSeleccionar").change(function () {
    $("input[name='examenes']").prop("checked", $(this).prop("checked"));
});

$("#btnEliminar").on("click", function (e) {
    var idLaboratorio = $('#idLaboratorio').val();
    var Laboratorio = $('#Nombrelab').val();
    var selectedElements = [];

    $.each($("input[name='examenes']:checked"), function () {
        selectedElements.push($(this).val());
    });
    var ids = selectedElements.toString();

    if (selectedElements.length === 0) {
        e.preventDefault();
        jAlert("Debe seleccionar al menos un examen/establecimiento", "Aviso");
        return false;
    } else {
        jConfirm("¿Está seguro de eliminar los exámenes seleccionados?", "Confirmar solicitud", function (rpta) {
            if (rpta) {
                window.location = URL_BASE + "Laboratorio/EliminarExamenes?idLaboratorio=" + idLaboratorio + '&examenes=' + ids + '&tipo=' + 1 + '&NombreLab=' + Laboratorio;
            }
        });
    }
});

$("#btnEliminarTodos").on("click", function (e) {
    var idLaboratorio = $('#idLaboratorio').val();
    var Laboratorio = $('#Nombrelab').val();
    var ids = "";
    jConfirm("¿Está seguro de eliminar todos los exámenes del establecimiento?", "Confirmar solicitud", function (rpta) {
        if (rpta) {
            window.location = URL_BASE + "Laboratorio/EliminarExamenes?idLaboratorio=" + idLaboratorio + '&examenes=' + ids + '&tipo=' + 0 + '&NombreLab=' + Laboratorio;
        }
    });
});

function isNumberKey(evt) {
    var charCode = (evt.which) ? evt.which : event.keyCode
    if (charCode > 31 && (charCode < 48 || charCode > 57))
        return false;
    return true;
}

function GrabarSello() {
    var idLaboratorio = $('#idLaboratorio').val();
    var Laboratorio = $('#Nombrelab').val();
    var sello = $('#base64Sello').val();
    var selectedElements = [];
    $.each($("input[name='examenes']:checked"), function () {
        selectedElements.push($(this).val());
    });
    var ids = selectedElements.toString();
    if (selectedElements.length === 0) {
        jAlert("Debe seleccionar al menos un examen.", "Aviso");
        return false;
    } else {
        jConfirm("¿Está seguro de agregar el sello a los exámenes seleccionados?", "Confirmar solicitud", function (rpta) {
            if (rpta) {
                
                $.ajax({
                    url: URL_BASE + "Laboratorio/SubirSelloEstablecimiento",
                    type: 'POST',
                    contentType: 'application/json',
                    data: JSON.stringify({
                        idLaboratorio: idLaboratorio,
                        examenes: ids,
                        NombreLab: Laboratorio,
                        sello: sello
                    }),
                    success: function (response) {
                        jAlert("Se incorporó el sello a los exámenes seleccionados", "Alerta", function (rpta) {
                            if (rpta) {
                                window.location = URL_BASE + "Laboratorio/AgregarExamenes?id=" + idLaboratorio;
                            }
                        });
                    }
                });
            }
        });
    }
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

function VerSello(rutaSello) {
    var sello = '';
    $.ajax({
        url: URL_BASE + "Laboratorio/GetImageEESS",
        type: 'POST',
        data: {rutaSello: rutaSello},
        success: function (response) {
            sello = '<img src="' + response + '" style="display:block; margin:auto" />';
            $('#verSello').html(sello);
        }
    });
}