
function createNewHandler() {
    debugger;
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

    confirmDeleteHandler();
});



$('#dialog-edit').on('click', '#btnGuardarExamen', function (e) {
    var idEstablecimiento = $('#idEstablecimiento').val();
    var form = $('#form').val();
    if (idEstablecimiento == '' && form == 1) {
        jAlert('Debe seleccionar un Establecimiento antes de agregar Exámenes', 'Aviso');
        return false;
    }

    $('#formAgregarExamen').submit();
});

$("body").on("submit", "#formAgregarExamenUsuario", function (e) {
    var ok = false;
    $('#ExamenTable tr')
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

$("#chkSeleccionar").change(function () {
    $("input[name='chkEliminar']").prop("checked", $(this).prop("checked"));
});

$("#btnEliminar").on("click", function (e) {
    var idUsuario = $('#idUsuario').val();
    var usuario = $('#usuario').val();
    var selectedElements = [];

    $.each($("input[name='chkEliminar']:checked"), function () {
        selectedElements.push($(this).val());
    });
    var ids = selectedElements.toString();

    if (selectedElements.length === 0) {
        e.preventDefault();
        jAlert("Debe seleccionar al menos un examen/establecimiento", "Aviso");
        return false;
    } else {
        jConfirm("¿Está seguro de eliminar los exámenes/establecimientos seleccionados?", "Eliminar", function (rpta) {
            if (rpta) {
                window.location = URL_BASE + "Usuario/EliminarExamenConsulta?idUsuario=" + idUsuario + '&usuario=' + usuario + '&ids=' + ids;
            }
        });
    }
});

$("#btnEliminarTodos").on("click", function (e) {
    var idUsuario = $('#idUsuario').val();
    var usuario = $('#usuario').val();
    jConfirm("¿Está seguro de eliminar todos los exámenes/establecimientos del usuario?", "Eliminar todo", function (rpta) {
        if (rpta) {
            window.location = URL_BASE + "Usuario/EliminarTotalExamen?idUsuario=" + idUsuario + '&usuario=' + usuario;
        }
    });
});

$("#btnDeleteAll").on("click", function (e) {
    var idUsuario = $('#idUsuario').val();

    jConfirm("¿Está seguro de eliminar todos los exámenes del usuario?", "Eliminar todo", function (rpta) {
        if (rpta) {
            window.location = URL_BASE + "Usuario/DeleteUsuarioEnfermedadExamen?idUsuario=" + idUsuario;
        }
    });
});

$("#btnDelete").on("click", function (e) {
    var idUsuario = $('#idUsuario').val();

    jConfirm("¿Está seguro de eliminar el/los exámenes seleccionados?", "Eliminar Examen", function (rpta) {
        if (rpta) {
            var selectedElements = [];

            $.each($("input[name='chkEliminarExamen']:checked"), function () {
                selectedElements.push($(this).val());
            });
            window.location = URL_BASE + "Usuario/EliminarEnfermedadExamen?idExamen=" + selectedElements + "&idUsuario=" + idUsuario;           
        }
    });
});

$("#chkSeleccionarExamen").change(function () {
    $("input[name='chkEliminarExamen']").prop("checked", $(this).prop("checked"));
});