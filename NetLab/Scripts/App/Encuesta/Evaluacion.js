const _modeloEvaluacion = {
    IdEvaluacion: 0,
    //IdEstablecimiento: 0,
    IdProgramacion: 0,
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
    Obligatoro: 0,
    FileEvidencia: ""
}

$("#btnGuardar").click(function (e) {
    e.preventDefault();
    //var idEstablecimiento = $('#idEstablecimiento').val();
    var IdProgramacion = $('#IdProgramacion').val();
    var NombreGerenteSalud = $('#NombreGerenteSalud').val();
    var NombreResponsableLaboratorio = $('#NombreResponsableLaboratorio').val();
    var NombreEntrevistado = $('#NombreEntrevistado').val();
    var CargoEntrevistado = $('#CargoEntrevistado').val();
    var Telefono = $('#Telefono').val();
    var Correo = $('#Correo').val();
    //var Establecimiento = $('#CodigoUnico').val();
    //var nombreDisa = $('#nombreDisa').val();

    if (IdProgramacion == undefined || IdProgramacion == '') {
        alert("La encuesta no presenta una programación previa","Error");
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
    var obligatorio = '';
    var comentario = ''
    var comentarioList = [];
    var comentarioListNoCh = [];
    var ok = true;

    $('input[type=radio]').each(function () {
        ValorRespuesta = $(this).val();
        IdPregunta = this.id;
        obligatorio = this.name.slice(5);
        if (this.checked) {
            $.each(document.getElementsByClassName("observacion"), function (i, item) {
                if (IdPregunta == this.id.replace('obs', '')) {
                    comentario = item.value;
                    comentarioList.push({
                        IdPregunta: IdPregunta,
                        ValorRespuesta: ValorRespuesta,
                        Observaciones: item.value,
                        Obligatorio: obligatorio
                    })
                }
            });
        }
        else {
            $.each(document.getElementsByClassName("observacion"), function (i, item) {
                if (IdPregunta == this.id.replace('obs', '')) {
                    comentario = item.value;
                    comentarioListNoCh.push({
                        IdPregunta: IdPregunta,
                        ValorRespuesta: ValorRespuesta,
                        Observaciones: item.value,
                        Obligatorio: obligatorio
                    })
                }
            });
        }
    });

    for (var i = 0; i < comentarioList.length; i++) {
        var IdPregunta = comentarioList[i].IdPregunta;
        comentarioListNoCh = comentarioListNoCh.filter((item) => item.IdPregunta != IdPregunta && item.Obligatorio == "True");
    }
    console.log(comentarioListNoCh);
    if (comentarioListNoCh.length > 2) {
        ok = false;
    }

    if (ok) {
        const evalua = {
            IdEvaluacion: _modeloEvaluacion.IdEvaluacion,
            //idEstablecimiento: idEstablecimiento,
            IdProgramacion: IdProgramacion,
            NombreGerenteSalud: NombreGerenteSalud,
            NombreResponsableLaboratorio: NombreResponsableLaboratorio,
            NombreEntrevistado: NombreEntrevistado,
            CargoEntrevistado: CargoEntrevistado,
            Telefono: Telefono,
            Correo: Correo,
            respuestas: comentarioList
            //Establecimiento: Establecimiento,
            //nombreDisa: nombreDisa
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
                        $.ajax({
                            url: URL_BASE + "Encuesta/ValidaTerminoEncuesta",
                            type: "GET",
                            contentType: "application/json; charset=utf-8",
                            data: { IdEvaluacion: response, tipo: 1 },
                            success: function (valida) {
                                if (valida == 'True') {
                                    alert("Se creó la evaluacion de manera exitosa.");
                                    $(':radio').attr('disabled', true);
                                    $("#btnGuardar").css("display", "none");
                                    //$("#btnNuevo").css("display", "block");
                                    console.log(evalua);
                                    console.log(JSON.stringify(evalua));
                                    $("#btnpdfhidden").attr('href', $("#btnpdfhidden").attr('href')); //+ '?evalua=' + JSON.stringify(evalua));
                                    console.log($("#btnpdfhidden").attr('href'));
                                    window.location = $("#btnpdfhidden").attr('href');
                                }
                                else {
                                    alert("Se registraron sus respuestas pero aun existen preguntas por responder.");
                                    $(':radio').attr('disabled', true);
                                    $("#btnGuardar").css("display", "none");
                                }
                            }
                        });
                    }
                }
            });
        }
    }
    else {
        alert('Existen preguntas que debe responder de forma obligatoria', 'Error');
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
    //var IdEvaluacion = $('#IdEvaluacion').val();
    //var idEstablecimiento = $('#idEstablecimiento').val();
    //var NombreGerenteSalud = $('#NombreGerenteSalud').val();
    //var NombreResponsableLaboratorio = $('#NombreResponsableLaboratorio').val();
    //var NombreEntrevistado = $('#NombreEntrevistado').val();
    //var CargoEntrevistado = $('#CargoEntrevistado').val();
    //var Telefono = $('#Telefono').val();
    //var Correo = $('#Correo').val();
    //var Establecimiento = $('#CodigoUnico').val();
    //var nombreDisa = $('#nombreDisa').val();

    //if (NombreGerenteSalud == undefined || NombreGerenteSalud == '') {
    //    alert("Ingrese nombre de gerente", "Error");
    //    return false;
    //}
    //if (NombreResponsableLaboratorio == undefined || NombreResponsableLaboratorio == '') {
    //    alert("Ingrese nombre de responsable laboratorio", "Error");
    //    return false;
    //}
    //if (NombreEntrevistado == undefined || NombreEntrevistado == '') {
    //    alert("Ingrese nombre de entrevistado", "Error");
    //    return false;
    //}
    //if (CargoEntrevistado == undefined || CargoEntrevistado == '') {
    //    alert("Ingrese cargo de entrevistado", "Error");
    //    return false;
    //}
    //if (Telefono == undefined || Telefono == '') {
    //    alert("Ingrese telefono", "Error");
    //    return false;
    //}
    //if (Correo == undefined || Correo == '') {
    //    alert("Ingrese correo", "Error");
    //    return false;
    //}

    var ValorRespuesta = '';
    var IdPregunta = '';
    var obligatorio = '';
    var comentario = ''
    var comentarioList = [];
    var comentarioListNoCh = [];
    var ok = true;

    $('input[type=radio]').each(function () {
        ValorRespuesta = $(this).val();
        IdPregunta = this.id;
        obligatorio = this.name.slice(5);
        if (this.checked) {
            $.each(document.getElementsByClassName("observacion"), function (i, item) {
                if (IdPregunta == this.id.replace('obs', '')) {
                    comentario = item.value;
                    comentarioList.push({
                        IdPregunta: IdPregunta,
                        ValorRespuesta: ValorRespuesta,
                        Observaciones: item.value,
                        Obligatorio: obligatorio
                    })
                }
            });
        }
        else {
            $.each(document.getElementsByClassName("observacion"), function (i, item) {
                if (IdPregunta == this.id.replace('obs', '')) {
                    comentario = item.value;
                    comentarioListNoCh.push({
                        IdPregunta: IdPregunta,
                        ValorRespuesta: ValorRespuesta,
                        Observaciones: item.value,
                        Obligatorio: obligatorio
                    })
                }
            });
        }
    });

    for (var i = 0; i < comentarioList.length; i++) {
        var IdPregunta = comentarioList[i].IdPregunta;
        comentarioListNoCh = comentarioListNoCh.filter((item) => item.IdPregunta != IdPregunta && item.Obligatorio == "True");
    }
    console.log(comentarioListNoCh);
    if (comentarioListNoCh.length > 2) {
        ok = false;
    }

    if (ok) {
        const evalua = {
            IdEvaluacion: $('#IdEvaluacion').val(),
            //idEstablecimiento: idEstablecimiento,
            //NombreGerenteSalud: NombreGerenteSalud,
            //NombreResponsableLaboratorio: NombreResponsableLaboratorio,
            //NombreEntrevistado: NombreEntrevistado,
            //CargoEntrevistado: CargoEntrevistado,
            //Telefono: Telefono,
            //Correo: Correo,
            respuestas: comentarioList
            //Establecimiento: Establecimiento,
            //nombreDisa: nombreDisa
        }

        $.ajax({
            url: URL_BASE + "Encuesta/EditarEvaluacionEncuesta",
            type: "POST",
            contentType: "application/json; charset=utf-8",
            data: JSON.stringify(evalua),
            success: function (response) {
                if (response > 0) {
                    $.ajax({
                        url: URL_BASE + "Encuesta/ValidaTerminoEncuesta",
                        type: "GET",
                        contentType: "application/json; charset=utf-8",
                        data: { IdEvaluacion: response, tipo: 2 },
                        success: function (valida) {
                            if (valida == 'True') {
                                alert("Se editó la evaluacion de manera exitosa.");
                                $("#btnEditar").css("display", "none");
                                $("#btnpdfhidden").attr('href', $("#btnpdfhidden").attr('href')); //+ '?evalua=' + JSON.stringify(evalua));
                                window.location = $("#btnpdfhidden").attr('href');
                            }
                            else {
                                alert("Se editaron sus respuestas pero aun existen preguntas por responder.");
                                $(':radio').attr('disabled', true);
                                $("#btnEditar").css("display", "none");
                            }
                        }
                    });
                }
            }
        });
    }
    else {
        alert('Existen preguntas que debe responder de forma obligatoria', 'Error');
    }
});

$('#btnBuscarProgramacion').click(function (e) {
    e.preventDefault();
    var _fechaDesde = $('#datepickerDesde').val();
    var _fechaHasta = $('#datepickerHasta').val();

    window.location = URL_BASE + "Encuesta/Programacion?fechaDesde=" + _fechaDesde + "&fechaHasta=" + _fechaHasta;
});


$('#btnGenerarProgramacion').click(function (e) {
    var IdEstablecimiento = $('#idEstablecimiento').val();
    var codigoUnico = $('#CodigoUnico').val().substring(3, 8);
    var observacion = $('#observacion').val();

    var myDate = new Date();
    var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
    var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
    var anio = myDate.getFullYear();

    var codigoProgramacion = codigoUnico + dia + mes + anio;

    const prg = {
        CodigoProgramacion: codigoProgramacion,
        IdEstablecimiento: IdEstablecimiento,
        Observacion: observacion
    }

    $.ajax({
        url: URL_BASE + "Encuesta/GrabarProgramacion",
        type: "POST",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify(prg),
        success: function (response) {
            if (response > 0) {
                alert("Se generó la programación de manera exitosa.");
                Cargar();
            }
            else {
                alert("Aún hay una encuesta y/o programación sin concluir para el mismo Laboratorio.");
            }
        }
    });
});

function Inactivar(IdProgramacion) {
    let alerta = confirm('¿Desea inactivar la programación?');
    if (alerta) {
        $.ajax({
            url: URL_BASE + "Encuesta/InactivarProgramacion",
            type: "GET",
            contentType: "application/json; charset=utf-8",
            data: {IdProgramacion: IdProgramacion},
            success: function (response) {
                if (response == 1) {
                    alert("Se inactivó la programación de manera exitosa.");
                    Cargar();
                }
                else {
                    alert("Error en la accion.");
                }
            }
        });
    }
}

$("#btnAgregar").click(function (e) {
    var IdProgramacion = $('#IdProgramacion').val();
    var IdUsuario = $('#IdUsuario').val();
    var Usuario = $('#Usuario').val();
    var rol = $('#rol').val();
    var IdItem = $('#IdItem').val();
    var IdItemF = $('#IdItemF').val();
    var mensaje = '';
    var MaxPreguntas = $('#MaxPreguntas').val();

    if (IdUsuario == '') {
        mensaje += 'Debe seleccionar un usuario.' + '\n';
    }
    if (rol == '') {
        mensaje += 'Debe ingresar el rol del usuario.' + '\n';
    }
    if (IdItem == '' || IdItem == 0) {
        mensaje += 'Ingrese número de la pregunta de inicio.' + '\n';
    }
    if (IdItemF == '' || IdItemF == 0) {
        mensaje += 'Ingrese número de la pregunta de final.' + '\n';
    }

    if (IdItemF > parseInt(MaxPreguntas)) {
        mensaje += 'El item final no debe exceder al ' + MaxPreguntas + '.' + '\n';
    }

    if (parseInt(IdItem) > parseInt(IdItemF)) {
        mensaje += 'Pregunta de inicio debe ser menor o igual a la pregunta final' + '\n';
    }

    if (mensaje != '') {
        alert(mensaje);
        return false;
    }
    else {
        const prgUser = {
            IdProgramacion: IdProgramacion,
            IdUsuarioResponsable: IdUsuario,
            Rol: rol,
            ItemInicio: IdItem,
            ItemFin: IdItemF
        }

        $.ajax({
            url: URL_BASE + "Encuesta/GrabarProgramacionUsuario",
            type: "POST",
            contentType: "application/json; charset=utf-8",
            data: JSON.stringify(prgUser),
            success: function (response) {
                if (response == 1) {
                    alert("Se registró la programación del usuario de manera exitosa.");
                    Cargar();
                }
                else {
                    alert("El usuario aun no culmina su actual encuesta.");
                }
            }
        });
        $("#Usuario").focus();
    }
})

$("#btnGenerar").click(function (e) {
    var IdEstablecimiento = $('#idEstablecimiento').val();
    var codigoUnico = $('#CodigoUnico').val().substring(3, 8);

    var myDate = new Date();
    var dia = (myDate.getDate() >= 10) ? myDate.getDate() : "0" + myDate.getDate();
    var mes = ((myDate.getMonth() + 1) >= 10) ? (myDate.getMonth() + 1) : "0" + (myDate.getMonth() + 1);
    var anio = myDate.getFullYear();

    var codigoProgramacion = codigoUnico + dia + mes + anio;

    const prg = {
        IdProgramacion: 0,
        CodigoProgramacion: codigoProgramacion,
        IdEstablecimiento: IdEstablecimiento,
        listaUsuario: usuarioList
    }

    $.ajax({
        url: URL_BASE + "Encuesta/GrabarProgramacion",
        type: "POST",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify(prg),
        success: function (response) {
            if (response == 1) {
                alert("Se generó la programación de comisionados de manera exitosa.");
                Cargar();
            }
            else {
                alert("Error en el registro.");
            }
        }
    });
});

function EliminarUsuario(IdProgramacion, IdUsuarioResponsable) {
    let alerta = confirm('¿Desea eliminar al usuario de la programación?');
    if (alerta) {
        $.ajax({
            url: URL_BASE + "Encuesta/EliminarProgramacionUsuario",
            type: "GET",
            contentType: "application/json; charset=utf-8",
            data: {
                IdProgramacion: IdProgramacion,
                IdUsuarioResponsable: IdUsuarioResponsable
            },
            success: function (response) {
                if (response == 1) {
                    alert("Se inactivó la programación de manera exitosa.");
                    Cargar();
                }
                else {
                    alert("Error en la accion.");
                }
            }
        });
    }
}

function handleChange(src) {
    var name = "obs" + src.id;
    if (src.value == 0) {   
        document.getElementById(name).innerHTML = "No se evidencia cumplimiento del requisito";
    }

    const TmpEval = {
        IdProgramacion: $('#IdProgramacion').val(),
        IdPregunta: src.id,
        ValorRespuesta: src.value,
        Observaciones: document.getElementById(name).innerHTML,
        NombreGerenteSalud: $('#NombreGerenteSalud').val(),
        NombreResponsableLaboratorio: $('#NombreResponsableLaboratorio').val(),
        NombreEntrevistado: $('#NombreEntrevistado').val(),
        CargoEntrevistado: $('#CargoEntrevistado').val(),
        Telefono: $('#Telefono').val(),
        Correo: $('#Correo').val()
    }

    $.ajax({
        url: URL_BASE + "Encuesta/InsertEncuestaTMPEvaluacion",
        type: "POST",
        contentType: "application/json; charset=utf-8",
        data: JSON.stringify(TmpEval),
        success: function () {
            
        }
    });
}

$("#btnVerReporte").click(function (e) {
    debugger;
    var IdProgramacion = $('#CodigoProgramacion').val();
    var fechaDesde = $('#datepickerDesde').val();
    var fechaHasta = $('#datepickerHasta').val();
    var IdCategoria = $('#sRequisito').val();

    var listaRequisitos = [];
    $('#listaRequisitos input:checked').each(function () {
        listaRequisitos.push($(this).attr('id'));
    });
    var estado = $('#estado').val();

    if (IdProgramacion == undefined) {
        IdProgramacion = 0;
    }

    var parametes = '?page=1&_IdProgramacion=' + IdProgramacion +
        '&fechaDesde=' + fechaDesde +
        '&fechaHasta=' + fechaHasta +
        '&IdCategoria=' + IdCategoria +
        '&IdSubCagoria=' + listaRequisitos +
        '&estado=' + estado
            
    window.location = URL_BASE + "Encuesta/Reportes" + parametes;
});

function GetListaRequisitos(IdCategoria) {
    $.ajax({
        url: URL_BASE + "Encuesta/ListaGrupoRequisitos",
        type: "GET",
        contentType: "application/json; charset=utf-8",
        data: {
            IdCategoria: IdCategoria
        },
        success: function (data) {
            var contenido = '';
            for (var i = 0; i < data.length; i++) {
                contenido += '<input class="form-check-input" type="checkbox" value="" id="' + data[i].IdSubCategoria + '">&nbsp' + data[i].NombreSubCategoria + '<br />';
            }
            $(".listaSelect").css("display", "block");
            $('#listaRequisitos').html(contenido);
            
        }
    });
}
        