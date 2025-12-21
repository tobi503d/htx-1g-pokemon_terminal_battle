/*

Show attack dmg, over pokemon, going op and slowly disapering (alpha value)

possible switch to buttons instead of numbers for input

under draw() add pokemonImage of player 1 and player 2
*/



String input = "";

float damage;

boolean fighting = false;
boolean pickPokemon = true;
boolean pickAttack = false;
boolean player1Picking = true;

int player1PokemonPicked;
int player1MovePicked;
int player2PokemonPicked;
int player2MovePicked;
int player1HP;
int player2HP;




//hp, attack, defence, sp attack, sp defence, speed, type [fire, water, grass, normal]

int[][] pokemon = new int[][] {
    //charmander
    {39, 52, 43, 60, 50, 65, 1} , 
    //squirtle
    {44, 48, 65, 50, 64, 43, 2} ,
    //bulbasaur
    {45, 49, 49, 65, 65, 45, 3} ,
    //rattata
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

//power, type [fire, water grass, normal], physical / special [1, 2]

int[][] moves = new int[][] {
    //ember
    {40, 1, 2} ,
    //water gun
    {40, 2, 2} ,
    //wine whip
    {45, 3, 1} ,
    //tackle
    {40, 4, 1}
};

PImage[] pokemonImage = new PImage[4];

void setup() {
    
    pokemonImage[0] = loadImage("Images/charmander.png");
    pokemonImage[1] = loadImage("Images/squirtle.png");
    pokemonImage[2] = loadImage("Images/bulbasaur.png");
    pokemonImage[3] = loadImage("Images/rattata.png");
    
    textSize(16);
    fill(#F214EF);
    fullScreen();
}



void draw() {
    if (fighting) {
        //add pokemonImage of player 1 and player 2
    }
}


float attack(int attackerPokemon, int attackerMove, int defenderPokemon) {
    
    /*
    make variables reliand on stats / moves
    check if attackStat is physical or special
    */
    int power = moves[attackerMove][0];
    int attackStat;
    int defenceStat;
    int type2 = 1;
    float stab;
    float type1 = typeChart[(moves[attackerMove][1] - 1)][pokemon[defenderPokemon][6]];
    
    
    
    //stab
    if (pokemon[attackerPokemon][6] == moves[attackerMove][1]) {
        stab = 1.3;
    } else {
        stab = 1;
    }
    
    //physical or special
    if (moves[attackerMove][2] == 1) {
        //physical
        attackStat = pokemon[attackerPokemon][1];
        defenceStat = pokemon[defenderPokemon][2];
    } else {
        //special
        attackStat = pokemon[attackerPokemon][3];
        defenceStat = pokemon[defenderPokemon][4];
    }
    
    
    damage = ((((((int(random(100)) ==  10) ? 4 : 2) / 5) + 2) * power * ((float)attackStat / defenceStat) / 50) + 2) * stab * type1 * type2;
    
    return damage;
}

void endRound() {
    player1Picking = true;
    pickAttack = true;
}

void keyPressed() {
    if (key >= '0' && key <= '9' && !fighting && input.length() < 1) {
        input += key;
        println(input);
        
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
                if (player1Picking) {
                    player1PokemonPicked = int(input) - 1;
                    player1Picking = false;
                    input = "";
                    player1HP = pokemon[player1PokemonPicked][0];
                } else {
                    player2PokemonPicked = int(input) - 1;
                    pickPokemon = false;
                    player1Picking = true;
                    pickAttack = true;
                    input = "";
                    player2HP = pokemon[player2PokemonPicked][0];
                }
            }  
            else if (pickAttack) {
                if (player1Picking) {
                    player1MovePicked = int(input) - 1;
                    player1Picking = false;
                    input = "";
                } else {
                    player2MovePicked = int(input) - 1;
                    fighting = true;
                    pickAttack = false;
                    player1Picking = true;
                    input = "";
                    if (pokemon[player1PokemonPicked][5] > pokemon[player2PokemonPicked][5]) {
                        player2HP -= int(attack(player1PokemonPicked, player1MovePicked, player2PokemonPicked));
                        if (player2HP > 0) {
                            player1HP -= int(attack(player2PokemonPicked, player2MovePicked, player1PokemonPicked));
                        }
                    } else {
                        player1HP -= int(attack(player2PokemonPicked, player2MovePicked, player1PokemonPicked));
                        if (player1HP > 0) {
                            player2HP -= int(attack(player1PokemonPicked, player1MovePicked, player2PokemonPicked));
                        }
                        
                    }
                    endRound();
                }
            }           
            
        } 
    }
    
}
