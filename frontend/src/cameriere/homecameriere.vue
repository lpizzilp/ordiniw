<template>
    <div>
        <div class="home-main">
            <div class="content">
                <h3><span>Ciao {{ loginObj.nome }}! 🎉</span></h3>
                <p>Accesso per:<strong>{{ sagra_name }}</strong></p>
                <button @click="handleBtnClick('Menu')" class="btn btn-primary"><i class="fas fa-utensils" style="margin-right: 10px;"></i>Inizia a Ordinare</button>
            </div>
            <div class="image">
                <img src="../assets/images/Cameriere.png" alt="" class="home-img" height="100%">
            </div>
        </div>
        <div class="divisore">
            <div class="div-funzioni">
                <span>Altre funzioni</span>
            </div>
        </div>
    </div>
</template>

<script>
import axios from "axios";

export default {
    name: "Cameriere",
    inject: ["eventBus"],

    data() {
        return {
            loginObj: { email: "", nome: "" },
            errors: [],

            showQuickVueEliminacode: false,
            reparto: undefined,
            sagra_name: "",
            MetodOrdineString: "",
            Btn: [],
            TypeMess: [],
            Display: [[]],
            togleTab: false,
            errore: false,
            Showeliminacode: true,
            IsIphone: false,
            Active: true
        };
    },

    created() {
        this.getUser();
    },

    methods: {
        scrollToTop() {
            window.scrollTo(0, 0);
        },

        async getUser() {
            console.log(this.$route.query.email)
            let user = await axios.get('/users/' + sessionStorage.getItem('SagraId') + '/' + this.$route.query.email)
            console.log('axios', user.data)
            this.loginObj.email = user.data.user_email
            this.loginObj.nome = user.data.user_name
            this.sagra_name = sessionStorage.getItem('SiglaHome')
        },

        cleanOldData(){
            axios.delete("/cartItem/" + this.loginObj.nome);
            sessionStorage.removeItem('localCart');
            sessionStorage.removeItem('cartTotal');
        },

        handleBtnClick(tipo) {
            this.cleanOldData()
            switch (tipo) {
                case "Menu":
                    this.matchUser = JSON.stringify({
                    user_id: this.loginObj.nome,
                    user_email: this.loginObj.email,
                    });
                    sessionStorage.setItem('MatchUser', this.matchUser);
                    sessionStorage.setItem('Username', this.loginObj.nome);
                    sessionStorage.setItem('filtro', "CAM");
                    sessionStorage.setItem('TipoOrdine', 'W');
                    this.$router.push("/menu");
                    break;
            
                default:
                    break;
            }
        },
    },
};
</script>

<style scoped>
.home-main,
.home-about,
.home-banner{
    padding: 2rem 9%;
}

.home-main {
    display: flex;
    align-items: center;
    flex-wrap: wrap-reverse;
    gap: 2rem;
    position: relative;
    overflow: hidden;
}

.home-main .content {
    flex: 1 1 41rem;
    text-align: center;
}

.home-main .content span {
    font-family: 'Satisfy', cursive;
    font-size: 4rem;
    color: #27ae60;
}

.home-main .content h3 {
    font-size: 4rem;
    color: #130f40;
    padding-top: 1rem;
}

.home-main .content p {
    font-size: 2rem;
    color: #000000a8;
    line-height: 1.5;
    padding: 1rem 0;
}


.home-main .content .btn-primary {
    width: 100%;
    margin-top: 0.5rem;
    font-size: 2.5rem;
    background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%);
    border: none;
    transform: translateY(0);
}

.home-main .content .btn-primary:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(39, 174, 96, 0.3);
}


.home-main .content .btn-secondary {
    background: linear-gradient(135deg, #f39c12 0%, #f1c40f 100%);
    border: none;
    color: white;
}

.home-main .content .btn-secondary:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(243, 156, 18, 0.3);
}

.home-main .content .btn-info {
    background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
    color: white;
}

.home-main .content .btn-info:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 25px rgba(52, 152, 219, 0.3);
}

.home-main .image {
    flex: 1 1 41rem;
    margin: 2rem 0;
    pointer-events: none;
}

.home-main .image .home-img {
    width: 100%;
}

.divisore{
    margin: 1rem 0;
    padding: 1rem 1rem;
    background-color: #f1f1f1;
}

.divisore .div-funzioni {
    display: block;
    text-align: center;
    background-color: white;
    border-radius: 10px;
    padding: 1rem;
    border-style: solid;
    border-width: 1px;
    border: 2px solid #2980b9;
}

.div-funzioni span {
    font-family: 'Satisfy', cursive;
    font-size: 2.5rem;
    color: #2980b9;
}



@media (max-width: 768px) {
    #menu-btn {
        display: inline-block;
    }

    .home-main .home-parallax-img {
        top: 0;
        right: 0;
        width: 100%;
    }

    .home-banner .grid-banner .content h3 {
        font-size: 15px !important;
    }

    .home-banner .grid-banner .content.center {
        padding-left: 0px !important;
    }

}

@media (max-width: 576px) {
    .home-main .content h3 {
        font-size: 3rem;
    }

    .home-main .content p {
        font-size: 2rem;
    }
}
</style>
