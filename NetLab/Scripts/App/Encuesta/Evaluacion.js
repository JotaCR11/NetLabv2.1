const _modeloEvaluacion = {
    IdEvaluacion: 0,
    IdEstablecimiento: 0,
    NombreGerenteSalud: "",
    NombreResponsableLaboratorio: "",
    NombreEntrevistado: "",
    CargoEntrevistado: "",
    Telefono: "",
    Correo: "",
    Establecimiento: "",
    nombreDisa: ""
}

const _modeloRespuesta = {
    IdEvaluacion: 0,
    IdPregunta: 0,
    ValorRespuesta: 0,
    Observaciones: "",
    FileEvidencia: ""
}

$("#btnGuardar").click(function (e) {
    e.preventDefault();
    var idEstablecimiento = $('#idEstablecimiento').val();
    var NombreGerenteSalud = $('#NombreGerenteSalud').val();
    var NombreResponsableLaboratorio = $('#NombreResponsableLaboratorio').val();
    var NombreEntrevistado = $('#NombreEntrevistado').val();
    var CargoEntrevistado = $('#CargoEntrevistado').val();
    var Telefono = $('#Telefono').val();
    var Correo = $('#Correo').val();
    var Establecimiento = $('#CodigoUnico').val();
    var nombreDisa = $('#nombreDisa').val();

    if (idEstablecimiento == undefined || idEstablecimiento == '') {
        alert("Debe seleccionar el laboratorio","Error");
        return false;
    }
    if (NombreGerenteSalud == undefined || NombreGerenteSalud == '') {
        alert("Ingrese nombre de gerente", "Error");
        return false;
    }
    if (NombreResponsableLaboratorio == undefined || NombreResponsableLaboratorio == '') {
        alert("Ingrese nombre de responsable laboratorio", "Error");
        return false;
    }
    if (NombreEntrevistado == undefined || NombreEntrevistado == '') {
        alert("Ingrese nombre de entrevistado", "Error");
        return false;
    }
    if (CargoEntrevistado == undefined || CargoEntrevistado == '') {
        alert("Ingrese cargo de entrevistado", "Error");
        return false;
    }
    if (Telefono == undefined || Telefono == '') {
        alert("Ingrese telefono", "Error");
        return false;
    }
    if (Correo == undefined || Correo == '') {
        alert("Ingrese correo", "Error");
        return false;
    }

    var ValorRespuesta = '';
    var IdPregunta = '';
    var comentario = ''
    var comentarioList = [];

        $('input[type=radio]').each(function () {
            if (this.checked) {
                ValorRespuesta = $(this).val();
                IdPregunta = this.id;
                $.each(document.getElementsByClassName("observacion"), function (i, item) {
                    if (IdPregunta == this.id) {
                        comentario = item.value;
                        comentarioList.push({
                            IdPregunta: IdPregunta,
                            ValorRespuesta: ValorRespuesta,
                            Observaciones: item.value
                        })
                    }
                });
            }
        });
    const evalua = {
        IdEvaluacion: _modeloEvaluacion.IdEvaluacion,
        idEstablecimiento: idEstablecimiento,
        NombreGerenteSalud: NombreGerenteSalud,
        NombreResponsableLaboratorio: NombreResponsableLaboratorio,
        NombreEntrevistado: NombreEntrevistado,
        CargoEntrevistado: CargoEntrevistado,
        Telefono: Telefono,
        Correo: Correo,
        respuestas: comentarioList,
        Establecimiento: Establecimiento,
        nombreDisa: nombreDisa
    }

    if (comentarioList.length < 95) {
        alert("Debe responder las 95 preguntas", "Error");
        return false;
    }

    if (_modeloEvaluacion.IdEvaluacion == 0) {
        //fetch("/Encuesta/GrabarEvaluacionEncuesta", {
        //    method: "POST",
        //    headers: { "Content-Type": "application/json; charset=utf-8" },
        //    body: JSON.stringify(evalua)
        //}).then(response => {
        //    return response.ok ? response.json() : Promise.reject(response)
        //}).then(responseJson => {
        //    //alert('Se creó la evaluacion de manera exitosa.');
        //    jConfirm("Se creó la evaluacion de manera exitosa.", "Registro Evaluacion", function (rpta) {
        //        if (rpta) {
        //            fetch("/Encuesta/ResultadoEvaluacion", {
        //                method: "POST",
        //                headers: { "Content-Type": "application/json; charset=utf-8" },
        //                body: JSON.stringify(evalua)
        //            }).then(response => {
        //                return response.ok ? response.json() : Promise.reject(response)
        //            })
        //        }
        //    })
        //});
        $.ajax({
            url: URL_BASE + "Encuesta/GrabarEvaluacionEncuesta",
            type: "POST",
            contentType: "application/json; charset=utf-8",
            data: JSON.stringify(evalua),
            success: function (response) {
                if (response > 0) {
                    alert("Se creó la evaluacion de manera exitosa.");
                    $("#btnGuardar").css("display", "none");
                    $("#btnNuevo").css("display", "block");
                    console.log(evalua);
                    console.log(JSON.stringify(evalua));
                    $("#btnpdfhidden").attr('href', $("#btnpdfhidden").attr('href')); //+ '?evalua=' + JSON.stringify(evalua));
                    console.log($("#btnpdfhidden").attr('href'));
                    window.location = $("#btnpdfhidden").attr('href');

                    
                    
                }
            }
        });
    }
   
});

$("#btnBuscar").click(function (e) {
    e.preventDefault();
    var _fechaDesde = $('#datepickerDesde').val();
    var _fechaHasta = $('#datepickerHasta').val();

    window.location = URL_BASE + "Encuesta/MonitoreoEvaluacion?fechaDesde=" + _fechaDesde + "&fechaHasta=" + _fechaHasta;
});

function SolicitarEdicion(IdEvaluacion) {
    let alerta = confirm('¿Desea autorizar edición de evaluacion?');
    if (alerta) {
        $.ajax({
            url: URL_BASE + "Encuesta/SolicitarEdicion",
            type: "GET",
            contentType: "application/json; charset=utf-8",
            data: { Id: IdEvaluacion },
            success: function (response) {
                if (response == IdEvaluacion) {
                    Cargar();
                }
            }
        });
    }
}

function Cargar() {
    location.reload(true);
}

$("#btnEditar").click(function (e) {
    e.preventDefault();
    var IdEvaluacion = $('#IdEvaluacion').val();
    var idEstablecimiento = $('#idEstablecimiento').val();
    var NombreGerenteSalud = $('#NombreGerenteSalud').val();
    var NombreResponsableLaboratorio = $('#NombreResponsableLaboratorio').val();
    var NombreEntrevistado = $('#NombreEntrevistado').val();
    var CargoEntrevistado = $('#CargoEntrevistado').val();
    var Telefono = $('#Telefono').val();
    var Correo = $('#Correo').val();
    var Establecimiento = $('#CodigoUnico').val();
    var nombreDisa = $('#nombreDisa').val();

    if (NombreGerenteSalud == undefined || NombreGerenteSalud == '') {
        alert("Ingrese nombre de gerente", "Error");
        return false;
    }
    if (NombreResponsableLaboratorio == undefined || NombreResponsableLaboratorio == '') {
        alert("Ingrese nombre de responsable laboratorio", "Error");
        return false;
    }
    if (NombreEntrevistado == undefined || NombreEntrevistado == '') {
        alert("Ingrese nombre de entrevistado", "Error");
        return false;
    }
    if (CargoEntrevistado == undefined || CargoEntrevistado == '') {
        alert("Ingrese cargo de entrevistado", "Error");
        return false;
    }
    if (Telefono == undefined || Telefono == '') {
        alert("Ingrese telefono", "Error");
        return false;
    }
    if (Correo == undefined || Correo == '') {
        alert("Ingrese correo", "Error");
        return false;
    }

    var ValorRespuesta = '';
    var IdPregunta = '';
    var comentario = ''
    var comentarioList = [];

    $('input[type=radio]').each(function () {
        if (this.checked) {
            ValorRespuesta = $(this).val();
            IdPregunta = this.id;
            $.each(document.getElementsByClassName("observacion"), function (i, item) {
                if (IdPregunta == this.id) {
                    comentario = item.value;
                    comentarioList.push({
                        IdPregunta: IdPregunta,
                        ValorRespuesta: ValorRespuesta,
                        Observaciones: item.value
                    })
                }
            });
        }
    });
    const evalua = {
        IdEvaluacion: IdEvaluacion,
        idEstablecimiento: idEstablecimiento,
        NombreGerenteSalud: NombreGerenteSalud,
        NombreResponsableLaboratorio: NombreResponsableLaboratorio,
        NombreEntrevistado: NombreEntrevistado,
        CargoEntrevistado: CargoEntrevistado,
        Telefono: Telefono,
        Correo: Correo,
        respuestas: comentarioList,
        Establecimiento: Establecimiento,
        nombreDisa: nombreDisa
    }

    $.ajax({
        url: URL_BASE + "Encuesta/EditarEvaluacionEncuesta",
        type: "POST",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify(evalua),
        success: function (response) {
            if (response > 0) {
                alert("Se editó la evaluacion de manera exitosa.");
                $("#btnEditar").css("display", "none");
                $("#btnNuevo").css("display", "block");
                console.log(evalua);
                console.log(JSON.stringify(evalua));
                $("#btnpdfhidden").attr('href', $("#btnpdfhidden").attr('href')); //+ '?evalua=' + JSON.stringify(evalua));
                console.log($("#btnpdfhidden").attr('href'));
                window.location = $("#btnpdfhidden").attr('href');
                

            }
        }
    });

});

$("#btnAgregar").click(function (e) {
    var contenido = '';
    var IdUsuario = $('#IdUsuario').val();
    var Usuario = $('#Usuario').val();
    var rol = $('#rol').val();
    var IdItem = $('#IdItem').val();
    var IdItemF = $('#IdItemF').val();
    var mensaje = '';

    //if (IdUsuario == '') {
    //    mensaje = 'Debe seleccionar un usuario.' + '\n';
    //}
    if (rol == '') {
        mensaje = 'Debe ingresar el rol del usuario.' + '\n';
    }
    if (IdItem == '' || IdItem == 0) {
        mensaje = 'Ingrese número de la pregunta de inicio.' + '\n';
    }
    if (IdItemF == '' || IdItemF == 0) {
        mensaje = 'Ingrese número de la pregunta de final.' + '\n';
    }

    if (IdItem > IdItemF) {
        mensaje = 'Pregunta de inicio debe ser menor o igual a la pregunta final';
    }

    if (mensaje != '') {
        alert(mensaje);
        return false;
    }
    else {
        contenido += '<tr>';
        contenido += '<td>' + Usuario + '</td>';
        contenido += '<td>' + rol + '</td>';
        contenido += '<td> De la pregunta ' + IdItem + ' a la ' + IdItemF + '</td>';
        contenido += '<td><svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor" class="bi bi-trash" viewBox="0 0 16 16">';
        contenido += '<path d="M5.5 5.5A.5.5 0 0 1 6 6v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5m2.5 0a.5.5 0 0 1 .5.5v6a.5.5 0 0 1-1 0V6a.5.5 0 0 1 .5-.5m3 .5a.5.5 0 0 0-1 0v6a.5.5 0 0 0 1 0z" />';
        contenido += '<path d="M14.5 3a1 1 0 0 1-1 1H13v9a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V4h-.5a1 1 0 0 1-1-1V2a1 1 0 0 1 1-1H6a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1h3.5a1 1 0 0 1 1 1zM4.118 4 4 4.059V13a1 1 0 0 0 1 1h6a1 1 0 0 0 1-1V4.059L11.882 4zM2.5 3h11V2h-11z" />';
        contenido += '</svg></td>';
        contenido += '</tr>';
        $("#dtUserPr").css("display", "block");
        $("#DetalleUsuarios").append(contenido);
    }

    //contenido += '<div class="row">';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-3">';
    //contenido += '<span><b>Nuevo Comisionado: </b></span>';
    //contenido += '</div>';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-5">';
    //contenido += '<input class="form-control" type="text" id="Usuario" placeholder="Busque al usuario" />';
    ///*contenido += '<i class="bi bi-trash"></i>';*/

    

    //contenido += '<input hidden="hidden" id="IdUsuario2" name="IdUsuario2" />';
    //contenido += '</div>';
    //contenido += '</div><br />';

    //contenido += '<div class="row">';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-3">';
    //contenido += '<span><b>Rol: </b></span>';
    //contenido += '</div>';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-3">';
    //contenido += '<input class="form-control" type="text" id="rol" placeholder="Ingrese rol del comisionado" />';
    //contenido += '</div>';
    //contenido += '</div><br />';

    //contenido += '<div class="row">';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-3">';
    //contenido += '<span><b>Desde N° Item: </b></span>';
    //contenido += '</div>';
    //contenido += '<div class="col-xs-12 col-sm-12 col-md-12 col-lg-3">';
    //contenido += '<input type="number" id="IdItem" name="IdItem" min="1" max="95" />';
    //contenido += '<span> al </span>';
    //contenido += '<input type="number" id="IdItemF" name="IdItemF" min="1" max="95" />';
    //contenido += '</div>';
    //contenido += '</div><br />';

    $('#NuevoComisionado').append(contenido);
})