<template>
    <div class="checkout-container">
        <div class="checkout-form-container">
            <form id="checkoutForm" @submit="handleSubmit" novalidate autocomplete="off">
                <div class="checkout-heading">
                    <h3>Manca solo un passaggio</h3>
                </div>
                    <div class="form-group">
                        <input  type="text" name="Tavolo" id="Tavolo" placeholder="Inserisci il numero del tavolo" class="form-control"  v-model="checkoutObj.Tavolo"/>
                        <input  type="number" name="Coperti" id="Coperti" placeholder="Inserisci il numero di coperti" class="form-control" v-model="checkoutObj.Coperti"/>
                        <textarea  name="Note" id="Note" placeholder="Inserisci note aggiuntive" class="form-control"  v-model="checkoutObj.Note"></textarea>

                    </div>
                <div class="form-group details-group" id="General">
                    <div class="checkout-headings">
                        <h3 v-if="Ute"><span>Totale {{ calculateSummaryPrice()[3] }}€</span></h3>
                        <h3 v-if="Ute"><span>Totale per persona {{ calculatePersonaPrice() }}</span></h3>
                    </div>
                    
                </div>

                <div class="form-group">
                    <input type="submit" value="Conferma" class="btn" :disabled="buttonDisabled"/>
                </div>
                <div style="border: 2px black dotted; margin-top:2rem; border-bottom: none; padding-left: 5%; padding-right: 5%; border-radius: 10px 10px 0 0;">
                    <button class="btn" type="button" style="margin-top: 20px; background-color: #3498db;"
                        @click="BtnAction('Modifica')">Modifica</button>

                    <button class="btn" type="button" style="margin-top: 20px; background-color: #ff8902;"
                        @click="BtnAction('Annulla')">Annulla</button>
                </div>
            </form>
        </div>
        <QuickViewErrore v-if="Quickerrore" @childEvent="Quickshow"></QuickViewErrore>
    </div>
</template>

<script>
import axios from "axios";
import QuickViewErrore from "@/components/QuickViewErrore.vue";
import { mapState } from "vuex";

export default {
    name: "Checkout",
    data() {
        return {
            checkoutObj: { Tavolo: "", Coperti: "", Nominativo: "", Note: "", Telefono: "", Type: "", paymentMethod: "cash" },
            tempCoperti: "",
            cartItem: [],
            itemQuantity: [],
            Ute: sessionStorage.getItem('MatchUser'),
            type: sessionStorage.getItem('filtro') == 'PRE' ? sessionStorage.getItem('filtro') : sessionStorage.getItem('TipoOrdine'),
            Quickerrore: false,
            isCam: sessionStorage.getItem('filtro') === 'CAM',
            buttonDisabled: false
        };
    },

    created() {
        this.scrollToTop();
        this.getAllCartItem();
    },
    computed: {
        ...mapState(["allFoods"]),
        filterFoods: function () {
            return this.allFoods.filter((f) => this.matchID(f, this.cartItem));
        },
    },
    methods: {
        scrollToTop() {
            window.scrollTo(0, 0);
        },

        handleConfermaClick() {
            // Disabilita il pulsante
            this.buttonDisabled = true;

            setTimeout(() => {
                this.buttonDisabled = false;
            }, 500); // 1000 millisecondi = 1 secondo
        },

        availableTime: function () {
            var now = new Date();
            var currentMonth = ("0" + (now.getMonth() + 1)).slice(-2);
            var minRange = now.getFullYear() + "-" + currentMonth;
            var maxRange = (now.getFullYear() + 10) + "-" + currentMonth;
            document.getElementById("coCardEx").setAttribute("min", minRange);
            document.getElementById("coCardEx").setAttribute("max", maxRange);
        },

        matchID: function (food, cartArray) {
            let temp = "";
            cartArray.forEach(element => {
                if (food.food_id == element) {
                    temp = food;
                }
            });
            return temp;
        },

        calculatePersonaPrice: function () {
            const total = this.calculateSummaryPrice()[3];
            const coperti = parseInt(this.checkoutObj.Coperti);
            if (!coperti || isNaN(coperti)) {
                return 'calcolo...';
            }
            let personaTotal = total / coperti;
            return personaTotal.toFixed(2) + '€';
        },

        calculateSummaryPrice: function () {
            // Se presente in sessione, usa il totale già calcolato dal carrello
            const cachedTotal = sessionStorage.getItem('cartTotal');
            if (cachedTotal) {
                const total = parseFloat(cachedTotal);
                return [total, 0, 0, total];
            }

            // Fallback: calcolo sicuro (corregge il bug dell'indice sfasato tramite ricerca per ID)
            let subtotal = 0;
            let discount = 0;
            let delivery = 0;
            for (let i = 0; i < this.cartItem.length; i++) {
                const foodId = this.cartItem[i];
                const quantity = this.itemQuantity[i];
                const food = this.filterFoods.find(f => f.food_id == foodId);
                if (food) {
                    const price = parseFloat(food.food_price) - parseFloat(food.food_discount || 0);
                    subtotal += price * quantity;
                }
            }
            let total = subtotal;
            return [subtotal, discount, delivery, total];
        },
        async getAllCartItem() {
            if (sessionStorage.getItem('MatchUser')) {
                // Leggi gli articoli dalla cache locale per evitare la chiamata al DB
                const cachedCart = sessionStorage.getItem('localCart');
                if (cachedCart) {
                    try {
                        const localCart = JSON.parse(cachedCart);
                        this.cartItem = [];
                        this.itemQuantity = [];
                        Object.entries(localCart).forEach(([food_id, quantity]) => {
                            this.cartItem.push(food_id);
                            this.itemQuantity.push(quantity);
                        });
                        return; // Evita la chiamata API
                    } catch (e) {
                        console.error("Errore nel caricamento del carrello locale nel checkout", e);
                    }
                }

                // Fallback DB se la cache è vuota o corrotta
                try {
                    var existItem = await axios.get("/cartItem/" + sessionStorage.getItem('Username'));
                    if (existItem.errMsg) { this.Quickerrore = true; return; }
                } catch (error) {
                    this.Quickerrore = true; return;
                }
                existItem.data.forEach(element => {
                    this.cartItem.push(element.food_id);
                    this.itemQuantity.push(element.item_qty);
                });
            }
        },

        BtnAction: function (click) {
            switch (click) {
                case "Modifica":
                    this.$router.push("/cart")
                    break;
                case "Annulla":
                    this.deleteEndOrder();
                    break;
            }
        },

        inputUpcase: function (e) {
            e.target.value = e.target.value.toUpperCase();
        },

        async sendBillDetails(idSagra, billId, foodId, qty) {
            let callURL = null
            let Details = null
            if (sessionStorage.getItem('filtro') === 'PRE') {
                Details = {
                    id_sagra: idSagra,
                    book_id: parseInt(billId),
                    food_id: foodId,
                    item_qty: parseInt(qty)
                };
                callURL = "/prenotazione/dettaglio"
            } else {
                Details = {
                    id_sagra: idSagra,
                    bill_id: parseInt(billId),
                    food_id: foodId,
                    item_qty: parseInt(qty)
                };
                callURL = "/billdetails";
            }
            try {
                const response = await axios.post(callURL, Details);
                if (response.errMsg) {
                    throw new Error("Whoops!");
                }
            } catch (error) {
                throw new Error("Whoops!");
            }
        },

        currentTime: function () {
            var now = new Date();
            var day = ("0" + now.getDate()).slice(-2);
            var month = ("0" + (now.getMonth() + 1)).slice(-2);
            var hour = ("0" + (now.getHours())).slice(-2);
            var min = ("0" + (now.getMinutes())).slice(-2);
            return now.getFullYear() + "-" + month + "-" + day + "T" + hour + ":" + min;

        },

        async handleSubmit(e) {
            e.preventDefault(); //importante
            this.handleConfermaClick()
            let billId = (await axios.get("/billstatus/new")).data;

            if (billId == "") billId = 1;
            else {
                billId = parseInt(billId.bill_id) + 1;
            }
            let billStatus = {
                id_sagra: sessionStorage.getItem('SagraId'),
                bill_id: parseInt(billId),
                user_id: sessionStorage.getItem('Username'),
                bill_tavolo: this.checkoutObj.Tavolo,
                bill_coperti: this.checkoutObj.Coperti,
                bill_when: this.currentTime(),
                bill_method: this.checkoutObj.paymentMethod,
                bill_discount: parseFloat(this.calculateSummaryPrice()[1]),
                bill_delivery: parseFloat(this.calculateSummaryPrice()[2]),
                bill_total: parseFloat(this.calculateSummaryPrice()[3]),
                bill_paid: "true",
                bill_status: 2,
                TipoCassa: sessionStorage.getItem('TipoOrdine'),
                Nominativo: this.checkoutObj.Nominativo,
                bill_note: this.checkoutObj.Note
            };

            try {
                const response = await axios.post("/billstatus", billStatus);
                if (response.errMsg) { this.Quickerrore = true; return; }
            } catch (error) {
                this.Quickerrore = true; return;
            }

            //COMMON -> dettaglio per tutti ----------------------------------------- 
            let detailPromises = []; // Array per memorizzare le promesse delle richieste di inserimento dei dettagli dell'ordine
            this.cartItem.forEach((foodId, index) => {
                detailPromises.push(this.sendBillDetails(sessionStorage.getItem('SagraId'), billStatus.bill_id, foodId, this.itemQuantity[index]));
            });
            try {
                await Promise.all(detailPromises);// Attendere il completamento di tutte le richieste di inserimento dei dettagli dell'ordine
            } catch (error) {
                this.Quickerrore = true;
                return;
            }
            this.deleteEndOrder();
        },

        deleteEndOrder(){
            this.cartItem = [];
            this.itemQuantity = [];
            this.$router.push("/cameriere/homecameriere");
        }
    },
    components: {
        QuickViewErrore
    }
};
</script>

<style scoped>
.checkout-container {
    padding: 2rem 9%;
}

.checkout-container .checkout-form-container {
    background: #fff;
    height: 90vh;
}

.checkout-container .checkout-form-container form {
    position: absolute;
    top: 50%;
    left: 50%;
    transform: translate(-50%, -40%);
    max-width: 70rem;
    width: 100%;
    box-shadow: 0 1rem 1rem rgba(0, 0, 0, 0.05);
    border: 0.1rem solid rgba(0, 0, 0, 0.2);
    padding: 2rem;
    border-radius: 0.5rem;
    animation: fadeUp 0.4s linear;
}

.checkout-container .checkout-form-container form h3 {
    padding-bottom: 1rem;
    font-size: 2rem;
    text-transform: uppercase;
    color: #130f40;
    margin: 0;
}

.checkout-container .checkout-form-container form .form-control {
    margin: 0.7rem 0;
    border-radius: 0.5rem;
    background: #f7f7f7;
    padding: 2.2rem 1.2rem;
    font-size: 2rem;
    color: #130f40;
    text-transform: none;
    width: 100%;
    border-color: black;
}

.checkout-container .checkout-form-container form label {
    font-size: 2rem;
    margin: 0;
    padding: 0;
}

.checkout-container .checkout-form-container form span {
    font-size: 18px;
    padding-left: 5px;
    padding-right: 40px;
}

.checkout-container .checkout-form-container form .btn {
    margin: 1rem 0;
    width: 100%;
    text-align: center;
    cursor: pointer;
}

.checkout-container .checkout-form-container form p {
    padding-top: 1rem;
    font-size: 1.5rem;
    color: #666;
    margin: 0;
}

.checkout-container .checkout-form-container form p a:hover {
    color: #130f40;
    text-decoration: underline;
}

.checkout-container .checkout-form-container form .form-group {
    margin: 0;
}

.checkout-container .checkout-form-container form .form-group.details-group {
    display: block;
    margin-top: 20px;
    margin-bottom: 10px;
}

.checkout-container .checkout-form-container form .form-group .error-mess {
    font-size: 1.8rem;
    font-weight: bold;
    position: relative;
    color: rgb(243, 47, 47);
    margin: 0;
    padding: 0;
}

.checkout-container .checkout-form-container form .checkout-headings h3 span {
    color: #f38609;
}

.checkout-container .checkout-form-container form .checkout-headings p {
    color: #f38609;
    font-size: 2rem;
    padding: 0;
    padding-bottom: 20px;
    padding-left: 6px;
}


.checkout-container .checkout-form-container form .checkout-heading h3:first-of-type span {
    padding-right: 0px;
    color: #130f40;
}
</style>
