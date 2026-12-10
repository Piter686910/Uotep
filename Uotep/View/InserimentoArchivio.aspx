<%@ Page Title="Comandi" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="InserimentoArchivio.aspx.cs" Inherits="Uotep.InserimentoArchivio" %>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
   

    
</style>
    <script type="text/javascript">
        // Attendere che il DOM sia completamente caricato
        document.addEventListener('DOMContentLoaded', function () {
            var textBox = document.getElementById('TxtSub');
        // Se non usi ClientIDMode="Static", dovresti usare:
            // var textBox = document.getElementById('<%= TxtSub.ClientID %>');

            if (textBox) {
                textBox.addEventListener('input', function (event) {
                    // Salva la posizione attuale del cursore
                    var cursorPos = this.selectionStart;
                    var originalLength = this.value.length;

                    // Sostituisci tutti gli spazi con trattini
                    this.value = this.value.replace(/ /g, '-');

                    // Se la lunghezza è cambiata (cioè uno spazio è stato sostituito),
                    // e se l'ultimo carattere digitato era uno spazio (ora un trattino),
                    // riposiziona il cursore.
                    // Questa logica semplice funziona bene per sostituzioni 1 a 1.
                    if (this.value.length === originalLength) {
                        this.setSelectionRange(cursorPos, cursorPos);
                    } else {
                        // Se più spazi sono stati sostituiti o incollati,
                        // il cursore potrebbe andare alla fine.
                        // Per la semplice digitazione di uno spazio,
                        // cursorPos dovrebbe essere corretto.
                        this.setSelectionRange(cursorPos, cursorPos);
                    }
                });
            } else {
                console.error("Textbox con ID 'txtsub' non trovata.");
            }
        });
    </script>
    <script>


        function ShowErrorMessage(message) {
            $('#errorModal').modal('show');
        }
        function HideErrorMessage(message) {
            $('#errorModal').modal('hide');
        }
        // Mostra il popup
        function showModalQ() {
            $('#myModalQuartiere').modal('show');
        }

        // Nasconde il popup
        function hideModalQ() {
            $('#myModalQuartiere').modal('hide');
        }

        function showModal() {
            $('#ModalPratica').modal('show');
        }

        // Nasconde il popup
        function hideModal() {
            $('#ModalPratica').modal('hide');
        }
        //popup per la conferma inserimento
        $(document).ready(function () {
            $('#btnModalOk').click(function () {
                document.getElementById('<%=hdnConfermaUtente.ClientID%>').value = 'true';
                __doPostBack('<%=btSalva.UniqueID%>', ''); // Forza PostBack
                $('#confermaModal').modal('hide'); // Chiudi il modale dopo aver gestito l'OK
            });
        });

        //////////////

        //giudice
        function filterDropdownGiudice() {
            var input, filter, dropdown, options, i, txtValue;
            input = document.getElementById("txtGiudice");
            filter = input.value.toUpperCase();
            dropdown = document.getElementById('<%= DdlGiudiceI.ClientID %>');
            options = dropdown.getElementsByTagName("option");
            var suggestionsListDiv = document.getElementById('<%= suggestionsListG.ClientID %>');
            suggestionsListDiv.innerHTML = ""; // Pulisci la lista dei suggerimenti precedenti

            var suggestionsFound = false;

            if (filter.length > 0) { // Esegui il filtro solo se c'è testo nell'input
                for (i = 0; i < options.length; i++) {
                    txtValue = options[i].textContent || options[i].innerText;
                    if (txtValue.toUpperCase().indexOf(filter) > -1) {
                        suggestionsFound = true;
                        var suggestionElement = document.createElement("div");
                        suggestionElement.textContent = txtValue;
                        suggestionElement.classList.add("suggestion-item"); // Aggiungi una classe CSS per lo stile
                        suggestionElement.addEventListener('mouseover', function () { this.classList.add('suggestion-hover'); }); // Effetto hover con classe CSS
                        suggestionElement.addEventListener('mouseout', function () { this.classList.remove('suggestion-hover'); });
                        suggestionElement.addEventListener('click', function () {
                            input.value = this.textContent;
                            suggestionsListDiv.style.display = "none";
                        });
                        suggestionsListDiv.appendChild(suggestionElement);
                    }
                }
            }

            if (suggestionsFound) {
                suggestionsListDiv.style.display = "block";
            } else {
                suggestionsListDiv.style.display = "none";
            }
        }
        //quartiere
        <%--function filterDropdownQuartiere() {
            var input, filter, dropdown, options, i, txtValue;
            input = document.getElementById("txtQuartiere");
            filter = input.value.toUpperCase();
            dropdown = document.getElementById('<%= DdlQuartiereI.ClientID %>');
            options = dropdown.getElementsByTagName("option");
            var suggestionsListDiv = document.getElementById('<%= suggestionsListQ.ClientID %>');
            // Pulisci la lista dei suggerimenti precedenti
            suggestionsListDiv.innerHTML = "";

            var suggestionsFound = false; // Flag per verificare se sono stati trovati suggerimenti

            for (i = 0; i < options.length; i++) {
                txtValue = options[i].textContent || options[i].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    suggestionsFound = true; // Trovato almeno un suggerimento
                    var suggestionElement = document.createElement("div"); // Crea un div per ogni suggerimento
                    suggestionElement.textContent = txtValue;
                    suggestionElement.style.padding = "5px";
                    suggestionElement.style.cursor = "pointer";
                    suggestionElement.onmouseover = function () { this.style.backgroundColor = '#e0e0e0'; }; // Effetto hover
                    suggestionElement.onmouseout = function () { this.style.backgroundColor = '#f9f9f9'; };

                    suggestionElement.addEventListener('click', function () {
                        input.value = this.textContent;
                        suggestionsListDiv.style.display = "none";
                        return false;
                    });
                    suggestionsListDiv.appendChild(suggestionElement); // Aggiungi il suggerimento alla lista
                }
            }

            // Mostra o nascondi la lista dei suggerimenti in base a se sono stati trovati suggerimenti
            if (suggestionsFound && filter.length > 0) { // Mostra solo se ci sono suggerimenti e c'è testo nel textbox
                suggestionsListDiv.style.display = "block";
            } else {
                suggestionsListDiv.style.display = "none";
            }
        }--%>
        //tipo atto
       <%-- function filterDropdownTipoAtto() {
            var input, filter, dropdown, options, i, txtValue;
            input = document.getElementById("txtTipoAtto");
            filter = input.value.toUpperCase();
            dropdown = document.getElementById('<%= DdlTipoAttoI.ClientID %>');
            options = dropdown.getElementsByTagName("option");
            var suggestionsListDiv = document.getElementById('<%= suggestionsListTA.ClientID %>');
            // Pulisci la lista dei suggerimenti precedenti
            suggestionsListDiv.innerHTML = "";

            var suggestionsFound = false; // Flag per verificare se sono stati trovati suggerimenti

            for (i = 0; i < options.length; i++) {
                txtValue = options[i].textContent || options[i].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    suggestionsFound = true; // Trovato almeno un suggerimento
                    var suggestionElement = document.createElement("div"); // Crea un div per ogni suggerimento
                    suggestionElement.textContent = txtValue;
                    suggestionElement.style.padding = "5px";
                    suggestionElement.style.cursor = "pointer";
                    suggestionElement.onmouseover = function () { this.style.backgroundColor = '#e0e0e0'; }; // Effetto hover
                    suggestionElement.onmouseout = function () { this.style.backgroundColor = '#f9f9f9'; };

                    suggestionElement.addEventListener('click', function () {
                        input.value = this.textContent;
                        suggestionsListDiv.style.display = "none";
                        return false;
                    });
                    suggestionsListDiv.appendChild(suggestionElement); // Aggiungi il suggerimento alla lista
                }
            }

            // Mostra o nascondi la lista dei suggerimenti in base a se sono stati trovati suggerimenti
            if (suggestionsFound && filter.length > 0) { // Mostra solo se ci sono suggerimenti e c'è testo nel textbox
                suggestionsListDiv.style.display = "block";
            } else {
                suggestionsListDiv.style.display = "none";
            }
        }--%>
        //Inviata
        function filterDropdownInviata() {
            var input, filter, dropdown, options, i, txtValue;
            input = document.getElementById("txtInCarico");
            filter = input.value.toUpperCase();
            dropdown = document.getElementById('<%= DdlInviatiI.ClientID %>');
            options = dropdown.getElementsByTagName("option");
            var suggestionsListDiv = document.getElementById('<%= suggestionsListInCarico.ClientID %>');
            // Pulisci la lista dei suggerimenti precedenti
            suggestionsListDiv.innerHTML = "";

            var suggestionsFound = false; // Flag per verificare se sono stati trovati suggerimenti

            for (i = 0; i < options.length; i++) {
                txtValue = options[i].textContent || options[i].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    suggestionsFound = true; // Trovato almeno un suggerimento
                    var suggestionElement = document.createElement("div"); // Crea un div per ogni suggerimento
                    suggestionElement.textContent = txtValue;
                    suggestionElement.style.padding = "5px";
                    suggestionElement.style.cursor = "pointer";
                    suggestionElement.onmouseover = function () { this.style.backgroundColor = '#e0e0e0'; }; // Effetto hover
                    suggestionElement.onmouseout = function () { this.style.backgroundColor = '#f9f9f9'; };

                    suggestionElement.addEventListener('click', function () {
                        input.value = this.textContent;
                        suggestionsListDiv.style.display = "none";
                        return false;
                    });
                    suggestionsListDiv.appendChild(suggestionElement); // Aggiungi il suggerimento alla lista
                }
            }

            // Mostra o nascondi la lista dei suggerimenti in base a se sono stati trovati suggerimenti
            if (suggestionsFound && filter.length > 0) { // Mostra solo se ci sono suggerimenti e c'è testo nel textbox
                suggestionsListDiv.style.display = "block";
            } else {
                suggestionsListDiv.style.display = "none";
            }
        }
        //Indirizzo
        function filterDropdownIndirizzo() {
            var input, filter, dropdown, options, i, txtValue;
            input = document.getElementById("txtIndirizzo");
            filter = input.value.toUpperCase();
            dropdown = document.getElementById('<%= DdlIndirizzoI.ClientID %>');
            options = dropdown.getElementsByTagName("option");
            var suggestionsListDiv = document.getElementById('<%= suggestionsListI.ClientID %>');
            // Pulisci la lista dei suggerimenti precedenti
            suggestionsListDiv.innerHTML = "";

            var suggestionsFound = false; // Flag per verificare se sono stati trovati suggerimenti

            for (i = 0; i < options.length; i++) {
                txtValue = options[i].textContent || options[i].innerText;
                if (txtValue.toUpperCase().indexOf(filter) > -1) {
                    suggestionsFound = true; // Trovato almeno un suggerimento
                    var suggestionElement = document.createElement("div"); // Crea un div per ogni suggerimento
                    suggestionElement.textContent = txtValue;
                    suggestionElement.style.padding = "5px";
                    suggestionElement.style.cursor = "pointer";
                    suggestionElement.onmouseover = function () { this.style.backgroundColor = '#e0e0e0'; }; // Effetto hover
                    suggestionElement.onmouseout = function () { this.style.backgroundColor = '#f9f9f9'; };

                    suggestionElement.addEventListener('click', function () {
                        input.value = this.textContent;
                        suggestionsListDiv.style.display = "none";
                        return false;
                    });
                    suggestionsListDiv.appendChild(suggestionElement); // Aggiungi il suggerimento alla lista
                }
            }

            // Mostra o nascondi la lista dei suggerimenti in base a se sono stati trovati suggerimenti
            if (suggestionsFound && filter.length > 0) { // Mostra solo se ci sono suggerimenti e c'è testo nel textbox
                suggestionsListDiv.style.display = "block";
            } else {
                suggestionsListDiv.style.display = "none";
            }
        }

    </script>


    <div class="jumbotron">
        <div style="margin-top: -50px!important">
            <%-- <asp:Literal ID="ProtocolloLiteral" runat="server"></asp:Literal>
            <p class="text-center lead">INSERISCI UNA NUOVA PRATICA</p>--%>
            <div class="dashboard-header">
                <h1><span class="fa-solid fa-gear fa-spin"></span>INSERIMENTO PRATICA IN ARCHIVIO EDILIZIA</h1>
            </div>
        </div>
        <div class="panel panel-default">
            <div class="panel-body">


                <div class="container">
                    <div class="tab-content">
                        <div class="custom-border p-3">

                            <!-- PRIMA RIGA: 3 elementi (col-md-4) -->
                            <div class="row mb-3">


                                <!-- 1. Quartiere -->
                                <div class="col-md-4">
                                    <label for="DdlQuartiere">Quartiere</label>
                                    <asp:RequiredFieldValidator ID="RqFile" runat="server" ControlToValidate="DdlQuartiere" InitialValue="0" ErrorMessage="Selezionare un quartiere" ForeColor="Red" ValidationGroup="bt" Display="Dynamic"> </asp:RequiredFieldValidator>

                                    <div id="suggestionsListQuartiere" runat="server" style="display: none; border: 1px solid #ccc; background-color: #f9f9f9; position: absolute; z-index: 1000; width: 200px;">
                                    </div>

                                    <asp:DropDownList ID="DdlQuartiere" runat="server" CssClass="form-control mt-1" OnSelectedIndexChanged="DdlQuartiere_SelectedIndexChanged" AutoPostBack="true" />
                                </div>

                                <!-- 2. Data Inserimento -->
                                <div class="col-md-4">
                                    <label for="txtDataInserimento">Data Inserimento</label>
                                    <asp:TextBox ID="txtDataInserimento" runat="server" CssClass="form-control data-auto" Enabled="false" Font-Bold="true" />
                                </div>

                                <!-- 3. Data Inizio Attività -->
                                <div class="col-md-4">
                                    <label for="txtDataInizioAttivita">Data Inizio Attività</label>
                                    <asp:TextBox ID="txtDataInizioAttivita" runat="server" CssClass="form-control data-auto" Font-Bold="true" autofocus="" />
                                    <asp:RegularExpressionValidator
                                        ID="RegularExpressionValidator2"
                                        runat="server"
                                        ControlToValidate="txtDataInizioAttivita"
                                        ValidationExpression="^(0[1-9]|[12][0-9]|3[01])\/(0[1-9]|1[0-2])\/(19|20)\d{2}$"
                                        ErrorMessage="la data deve essere dd/mm/aaaa"
                                        ForeColor="Red"
                                        ValidationGroup="bt"
                                        Display="Static">
                                    </asp:RegularExpressionValidator>
                                </div>

                            </div>

                            <!-- SECONDA RIGA: 2 elementi (col-md-4) -->
                            <div class="row">

                                <!-- 5. Nr Pratica -->
                                <div class="col-md-4">
                                    <label for="txtPratica">Nr Pratica</label>
                                    <asp:TextBox ID="txtPratica" runat="server" CssClass="form-control" ForeColor="Red" Font-Bold="true" Enabled="false" />
                                    <div class="mt-2">
                                        <asp:CheckBox ID="CkBis" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label ms-1 me-2" for="CkBis">Bis</label>
                                        <asp:CheckBox ID="CkTris" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label ms-1 me-2" for="CkTris">Tris</label>
                                        <asp:CheckBox ID="CkQuater" runat="server" CssClass="form-check-input" />
                                        <label class="form-check-label ms-1" for="CkQuater">Quater</label>
                                    </div>
                                </div>

                                <!-- 4. Data Ultimo Intervento -->
                                <div class="col-md-4">
                                    <label for="txtDataUltimoIntervento">Data Ultimo Intervento</label>
                                    <asp:TextBox ID="txtDataUltimoIntervento" runat="server" CssClass="form-control data-auto" />
                                    <asp:RegularExpressionValidator
                                        ID="RegularExpressionValidator1"
                                        runat="server"
                                        ControlToValidate="txtDataUltimoIntervento"
                                        ValidationExpression="^(0[1-9]|[12][0-9]|3[01])\/(0[1-9]|1[0-2])\/(19|20)\d{2}$"
                                        ErrorMessage="la data deve essere dd/mm/aaaa"
                                        ForeColor="Red"
                                        ValidationGroup="bt"
                                        Display="Static">
                                    </asp:RegularExpressionValidator>
                                </div>

                                <div class="col-md-4">
                                    <label for="DdlIndirizzo">Indirizzo</label>

                                    <!-- DropDownList occupa metà spazio -->

                                    <asp:TextBox ID="txtIndirizzo" runat="server" AutoPostBack="false" onkeyup="filterDropdownIndirizzo()" Style="width: 300px;" ClientIDMode="Static" CssClass="form-control"></asp:TextBox>
                                    <div id="suggestionsListI" runat="server" style="display: none; border: 1px solid #ccc; background-color: #f9f9f9; position: absolute; z-index: 1000; width: 200px;">
                                    </div>

                                    <asp:DropDownList ID="DdlIndirizzoI" runat="server" CssClass="form-control" Style="display: none" />

                                </div>
                            </div>

                        </div>
                        <div class="row  custom-border">
                            <div class="col-md-4">

                                <div class="form-group mb-3">
                                    <label for="txtResponsabile">Responsabile</label>
                                    <asp:TextBox ID="txtResponsabile" runat="server" CssClass="form-control" />


                                </div>
                                <!-- Indirizzo e TextBox sulla stessa riga -->


                            </div>
                            <div class="col-md-4">
                                <div class="form-group mb-3">
                                    <label for="txtNatoA">Nato A</label>
                                    <asp:TextBox ID="txtNatoA" runat="server" CssClass="form-control" />

                                </div>
                                <div class="form-group mb-3" style="margin-top: 60px">
                                    <!-- Pulsante per aggiungere alla lista Responsabili -->
                                    <asp:Button ID="btAggiungi" runat="server" Text="+ Aggiungi alla Lista"
                                        CssClass="btn btn-primary mt-3" OnClick="btAggiungi_Click" />
                                </div>
                            </div>
                            <div class="col-md-4">

                                <div class="form-group mb-3">
                                    <label for="txtDataNascita">Data Nascita</label>

                                    <asp:TextBox ID="txtDataNascita" runat="server" AutoPostBack="false" onkeyup="filterDropdownTipoProv()" Style="width: 300px;" ClientIDMode="Static" CssClass="form-control data-auto"></asp:TextBox>

                                </div>


                            </div>
                        </div>
                        <%-- responsabili --%>
                        <div class="row  custom-border">

                            <!-- Tabella Responsabili (GridView) -->
                            <asp:GridView ID="gvResponsabili" runat="server" AutoGenerateColumns="false"
                                CssClass="table table-bordered table-striped" OnRowCommand="gvResponsabili_RowCommand">
                                <Columns>
                                    <asp:BoundField DataField="Responsabile" HeaderText="Responsabile" />
                                    <asp:BoundField DataField="comuneNascita" HeaderText="Comune di Nascita" />
                                    <asp:BoundField DataField="DataNascita" HeaderText="Data Nascita" />
                                    <asp:TemplateField HeaderText="Cancella">
                                        <ItemTemplate>
                                            <asp:LinkButton ID="btnRimuovi" runat="server" CommandName="Rimuovi"
                                                CommandArgument='<%# Container.DataItemIndex %>'
                                                CssClass="btn btn-danger btn-sm">Rimuovi</asp:LinkButton>
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>
                            </asp:GridView>

                        </div>
                        <%-- dati catastali --%>
                        <div class="row  custom-border">
                            <div class="col-md-6">

                                <div class="form-group mb-3">
                                    <label for="txtSezione">Dati Catastali N.C.E.U.</label>
                                    <div class="form-group mb-3">
                                        <asp:TextBox ID="txtSezione" runat="server" MaxLength="3" Style="width: 80px; display: inline-block !important;" CssClass="form-control" placeholder="Sezione"></asp:TextBox>
                                        <asp:TextBox ID="TxtFoglio" runat="server" MaxLength="4" Style="width: 80px; display: inline-block !important; margin-left: 5px;" CssClass="form-control" placeholder="Foglio"></asp:TextBox>
                                        <asp:TextBox ID="TxtParticella" runat="server" MaxLength="5" Style="width: 80px; display: inline-block !important; margin-left: 5px;" CssClass="form-control" placeholder="Part.lla"></asp:TextBox>
                                        <asp:TextBox ID="TxtSub" runat="server" Style="width: 150px; display: inline-block !important; margin-left: 5px;" CssClass="form-control" placeholder="Sub" ClientIDMode="Static"></asp:TextBox>

                                    </div>
                                </div>
                                <div class="form-group mb-3">
                                    <label for="txtSezione">Dati Catastali N.C.T.</label>
                                    <div class="form-group mb-3">
                                        <asp:TextBox ID="txtFoglioNct" runat="server" MaxLength="3" Style="width: 100px; display: inline-block !important;" CssClass="form-control" placeholder="Foglio"></asp:TextBox>
                                        <asp:TextBox ID="txtParticellaNct" runat="server" MaxLength="4" Style="width: 100px; display: inline-block !important; margin-left: 5px;" CssClass="form-control" placeholder="Part."></asp:TextBox>

                                    </div>
                                </div>

                            </div>

                        </div>
                        <div class="row  custom-border">
                            <div class="col-md-12" style="display: inline-block">
                                <div class="form-group mb-3">
                                    <label for="txtNote">Note</label>
                                    <asp:TextBox ID="txtNote" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5" Style="margin-left: -10px; width: 100%; max-width: 980px;" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group mb-3">
                                    <label for="DdlTipoAttoI">Tipologia Abuso</label>

                                    <asp:DropDownList ID="DdlTipoAttoI" runat="server" CssClass="form-control" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group mb-3">
                                    <label for="txtGiudice">Giudice</label>
                                    <asp:TextBox ID="txtGiudice" runat="server" AutoPostBack="false" onkeyup="filterDropdownGiudice()" ClientIDMode="Static" CssClass="form-control"></asp:TextBox>
                                    <div id="suggestionsListG" runat="server" style="display: none; border: 1px solid #ccc; background-color: #f9f9f9; position: absolute; z-index: 1000; width: 200px;">
                                    </div>

                                    <asp:DropDownList ID="DdlGiudiceI" runat="server" Style="display: none;" CssClass="form-control" />
                                </div>
                            </div>
                            <div class="col-md-4">
                                <div class="form-group mb-3">

                                    <label for="txtInCarico" class="form-label">In Carico</label>
                                    <asp:TextBox ID="txtInCarico" runat="server" AutoPostBack="false" onkeyup="filterDropdownInviata()" ClientIDMode="Static" CssClass="form-control"></asp:TextBox>
                                    <div id="suggestionsListInCarico" runat="server" style="display: none; border: 1px solid #ccc; background-color: #f9f9f9; position: absolute; z-index: 1000; width: 200px;">
                                    </div>
                                    <asp:DropDownList ID="DdlInviatiI" runat="server" CssClass="form-control" Style="display: none" />

                                </div>
                            </div>

                        </div>
                    </div>



                    <div class="row  custom-border">
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkEvasa" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkEvasa">Evasa</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="Ck1089" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="Ck1089">1089</label>
                            </div>
                        </div>

                        <div class="col-md-2">
                            <div class="form-check">
                                <asp:CheckBox ID="CkSuoloPubblico" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkSuoloPubblico">Suolo Pubblico</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkVincoli" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkVincoli">Vincoli</label>
                            </div>
                        </div>
                        <div class="col-md-2">
                            <div class="form-check">
                                <asp:CheckBox ID="CkDemolita" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkDemolita">Demolita</label>
                            </div>
                        </div>


                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkPropPriv" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkEvasa">Prop. Privata</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkPropComunale" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkEvasa">Prop. Comunale</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkPropBeniCult" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkEvasa">Prop. Beni Cult.</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkPropAltri" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkEvasa">Prop. Altri Enti</label>
                            </div>
                        </div>
                        <div class="col-md-2 ">
                            <div class="form-check">
                                <asp:CheckBox ID="CkBeniConfiscati" runat="server" CssClass="form-check-input" />
                                <label class="form-check-label ms-2" for="CkBeniConfiscati">Beni Confiscati</label>
                            </div>
                        </div>


                    </div>
                </div>
            </div>
            <asp:HiddenField ID="hdnConfermaUtente" runat="server" Value="false" />
            <div class="row">
                <asp:Label ID="lblRisultatoAzione" runat="server" Text="" Visible="false" ForeColor="Green"></asp:Label>
                <div class="col-12 text-center">
                    <asp:Button Text="Salva" runat="server" OnClick="Salva_Click" CssClass="btn btn-primary mt-3" ID="btSalva" ValidationGroup="bt" />

                    <asp:Button ID="btCercaQuartiere" Text="Cerca Quartiere" runat="server" OnClick="apripopup_Click" ToolTip="Ricerca" CssClass="btn btn-primary mt-3" />
                    <asp:Button ID="btReturn" runat="server" Text="<< Back" OnClick="btReturn_Click" CssClass="btn btn-primary mt-3" />
                </div>
            </div>
        </div>
    </div>


    <!-- Modale Bootstrap quartiere -->
    <div class="modal fade" id="myModalQuartiere" tabindex="-1" aria-labelledby="modalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalLabel2">Ricerca Quartiere</h5>

                </div>
                <div class="modal-body">
                    <!-- Campi di input per la ricerca -->
                    <div class="form-group">
                        <label for="txtIndirizzoQuartiere">Indirizzo:</label>
                        <asp:TextBox ID="txtIndirizzoQuartiere" runat="server" CssClass="form-control" placeholder="Campo obbligatorio" />

                    </div>

                    <div class="form-group">
                        <!-- GridView nel popup -->
                        <asp:GridView ID="gvPopup" runat="server" AutoGenerateColumns="False" CssClass="table table-bordered"
                            OnRowDataBound="gvPopup_RowDataBound" OnRowCommand="gvPopup_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="ID_quartiere" HeaderText="ID" Visible="false" />
                                <asp:BoundField DataField="Toponimo" HeaderText="Toponimo" />
                                <asp:BoundField DataField="Quartiere" HeaderText="Quartiere" />
                                <asp:BoundField DataField="Specie" HeaderText="Specie" />
                                <asp:BoundField DataField="Nota" HeaderText="Nota" />
                                <asp:TemplateField ItemStyle-HorizontalAlign="Center">
                                    <ItemTemplate>
                                        <asp:Button ID="btnSelect" runat="server" Text="Seleziona" CommandName="Select" CommandArgument='<%# Eval("Quartiere") %>' CssClass="btn btn-success btn-sm" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>

                    </div>
                </div>
                <div class="modal-footer">
                    <!-- Bottone per avviare la ricerca -->
                    <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Cerca" OnClick="RicercaQuartiere_Click" />
                    <asp:Button ID="btnchiudi" runat="server" class="btn btn-secondary" Text="Chiudi" OnClick="btChiudi_Click" />
                </div>
            </div>
        </div>
    </div>
    <%-- Modale ricerca pratica --%>
    <div class="modal fade" id="ModalPratica" tabindex="-1" aria-labelledby="modalLabel" aria-hidden="true">
        <div class="modal-dialog modal-xl" style="width: 100%">
            <div class="modal-content">
                <div class="modal-header bg-dark text-white">
                    <h5 class="modal-title" id="modalLabel10">Ricerca Pratica</h5>
                    <%--<button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>--%>
                </div>

                <div class="modal-body">
                    <div id="DivGridPop" runat="server" class="section-box">
                        <div class="d-flex justify-content-between align-items-center mb-2 px-1">
                            <div class="small text-muted">
                                <asp:Label ID="lblInfoPagine" runat="server" Text="Pagina 1 di 10 "></asp:Label>
                                <strong>
                                    <asp:Label ID="lblNumRighe" runat="server" Text=""></asp:Label></strong>
                            </div>
                            <strong>
                                <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label></strong>
                        </div>
                        <div class="table-responsive">
                            <asp:GridView ID="GVRicercaPratica" runat="server" AutoGenerateColumns="False"
                                CssClass="table table-bordered table-hover"
                                OnRowDataBound="GVRicercaPratica_RowDataBound"
                                OnRowCommand="GVRicercaPratica_RowCommand"
                                OnDataBound="GVRicercaPratica_DataBound"
                                AllowPaging="true" PageSize="10"
                                OnPageIndexChanging="GVRicercaPratica_PageIndexChanging"
                                RowStyle-CssClass="GridViewRow"
                                AlternatingRowStyle-CssClass="GridViewAlternatingRow"
                                PagerSettings-Position="Top"
                                PagerSettings-Mode="NextPreviousFirstLast"
                                PagerSettings-FirstPageText="&laquo; Prima"
                                PagerSettings-LastPageText="Ultima &raquo;"
                                PagerSettings-NextPageText="Succ. &rsaquo;"
                                PagerSettings-PreviousPageText="&lsaquo; Prec.">

                                <Columns>
                                    <asp:BoundField DataField="id_Archivio" HeaderText="ID" Visible="false" />
                                    <asp:BoundField DataField="arch_numPratica"
                                        HeaderText="N° Pratica"
                                        ItemStyle-Font-Bold="true"
                                        ItemStyle-Wrap="false"
                                        HeaderStyle-Wrap="false" />
                                    <asp:BoundField DataField="arch_doppione"
                                        HeaderText="Dopp."
                                        ItemStyle-HorizontalAlign="Center"
                                        ItemStyle-CssClass="uppercase-text" />

                                    <asp:TemplateField HeaderText="Responsabile">
                                        <HeaderTemplate>
                                            Responsabile<br />
                                            <asp:TextBox ID="txtFilterResponsabile" runat="server" OnTextChanged="txtFilterResponsabile_TextChanged"
                                                AutoPostBack="True" CssClass="form-control form-control-sm" placeholder="Filtra..." />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <span class="uppercase-text"><%# Eval("arch_responsabile") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:TemplateField HeaderText="Indirizzo">
                                        <HeaderTemplate>
                                            Indirizzo<br />
                                            <asp:TextBox ID="txtFilterIndirizzo" runat="server" OnTextChanged="txtFilterIndirizzo_TextChanged"
                                                AutoPostBack="True" CssClass="form-control form-control-sm" placeholder="Filtra..." />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <span class="uppercase-text"><%# Eval("arch_indirizzo") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:BoundField DataField="arch_dataIns" HeaderText="Anno/Mese" DataFormatString="{0:yyyy/MM}" HtmlEncode="false" />

                                    <asp:TemplateField HeaderText="Note">
                                        <HeaderTemplate>
                                            Note<br />
                                            <asp:TextBox ID="txtFilterNote" runat="server" OnTextChanged="txtFilterNote_TextChanged"
                                                AutoPostBack="True" CssClass="form-control form-control-sm " placeholder="Filtra..." />
                                        </HeaderTemplate>
                                        <ItemTemplate>
                                            <span class="small uppercase-text"><%# Eval("arch_note") %></span>
                                        </ItemTemplate>
                                    </asp:TemplateField>

                                    <asp:BoundField DataField="arch_datault_intervento" HeaderText="Ultima Mod." DataFormatString="{0:dd/MM/yyyy}" HtmlEncode="false" />
                                    <asp:BoundField DataField="arch_matricola" HeaderText="Matr." />

                                    <asp:TemplateField ItemStyle-HorizontalAlign="Center">
                                        <ItemTemplate>
                                            <asp:Button ID="btnSelect" runat="server" Text="Seleziona"
                                                CommandName="Select"
                                                CommandArgument='<%# Eval("id_Archivio") + ";" + Eval("arch_numPratica") %>'
                                                CssClass="btn btn-success btn-sm" />
                                        </ItemTemplate>
                                    </asp:TemplateField>
                                </Columns>

                                <PagerStyle HorizontalAlign="Center" CssClass="pagination-ys" />
                            </asp:GridView>
                        </div>
                    </div>
                </div>

                <asp:HiddenField ID="HfStato" runat="server" />
                <asp:HiddenField ID="HfFiltroNote" runat="server" />
                <asp:HiddenField ID="HfFiltroIndirizzo" runat="server" />
                <asp:HiddenField ID="HfFiltroResponsabile" runat="server" />
                <asp:HiddenField ID="HfID" runat="server" />
                <asp:HiddenField ID="HfStorico" runat="server" />
                <div class="modal-footer bg-light">
                    <asp:Button ID="btChiudi" runat="server" CssClass="btn btn-secondary" Text="Esci" OnClick="chiudipopup_Click" />
                    <asp:Button ID="btBack" runat="server" class="btn btn-secondary" Text="Azzera Filtri" OnClick="btBack_Click" ToolTip="Torna alla lista completa" />

                </div>
            </div>
        </div>
    </div>


    <!-- Modale per conferma inserimento -->
    <div class="modal fade" id="confermaModal" tabindex="-1" role="dialog" aria-labelledby="confermaModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="confermaModalLabel">Conferma Azione</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Chiudi">
                        <span aria-hidden="true">×</span>
                    </button>
                </div>
                <div class="modal-body" id="modalMessaggioBody" style="color: red;">
                    <!-- Il messaggio verrà inserito qui tramite JavaScript -->
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-primary" id="btnModalOk">OK</button>

                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Annulla</button>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
