/*
Find picktures of pokemon and sink resolution manually
Resolution = 120 x 120

Show attack dmg, over pokemon, going op and slowly disapering (alpha value)
*/



String input = "";

float damage;

boolean fighting = false;
boolean pickPokemon = true;
boolean pickAttack = false;

//hp, attack, defence, sp attack, sp defence, speed, type [fire, water grass, normal]

int[][] pokemon = new int[][] {
    //charmander
    {39, 52, 43, 60, 50, 65, 1} , 
    //squirtle
    {44, 48, 65, 50, 64, 43, 2} ,
    //bulbasaur
    {45, 49, 49, 65, 65, 45, 3} ,
    //ratata
    {30, 56, 35, 25, 35, 72, 4} };

float[][] typeChart = new float[][] {
    //fire
    {1, 0.5, 2, 1} ,
    //water
    {2, 1, 0.5, 1} ,
    //grass
    {0.5, 2, 1, 1} ,
    //normal
    {1, 1, 1, 1} };

//power, type [fire, water grass, normal]

//check move stats, power, name

int[][] moves = new int[][] {
    //ember
    {40, 1},
    //watergun
    {40, 2},
    //grass move
    {40, 3},
    //tackle
    {40, 4}
};

void setup() {
    textSize(16);
    fill(#F214EF);
    fullScreen();
}



void draw() {
    
}


void attack() {

    /*
    make variables reliand on stats / moves
    check if attackstat is physical or special
    */
    int power = 1;
    int attackStat = 1;
    float stab = 1;
    float type1 = 1;
    float type2 = 1;
    damage = (((((((int(random(100))==10)? 4: 2)/5)+2)*power*attackStat)/50)+2)*stab*type1*type2;
}


void keyPressed() {
    if (key >= '0' && key <= '9' && !fighting) {
        input += key;
        
    }    
    
    // Delete
    else if (key == BACKSPACE || keyCode == BACKSPACE && !fighting) {
        if (input.length() > 0) {              
            input = input.substring(0, input.length() - 1);
        }
        
    }
    
    //Handles enter
    else if ((key == ENTER || key == RETURN)) {
        if (!input.equals("") && !fighting) {
            if (pickPokemon) {
                
                
                pickPokemon = false;
            }  
            else if (pickAttack) {
                attack();
                
                pickAttack = false;
            } 
        }
        
    }
}




