/*

Show attack dmg, over pokemon, going op and slowly disapering (alpha value)

possible switch to buttons instead of numbers for input
*/

float damage;

boolean gameFinished = false;
boolean fighting = false;
boolean pickPokemon = true;
boolean pickAttack = false;
boolean player1Picking = true;
boolean pokemonPicked;
boolean movePicked;

int player1PokemonPicked;
int player1MovePicked;
int player2PokemonPicked;
int player2MovePicked;
int player1HP;
int player2HP;
int scale = 3;




//hp, attack, defence, sp attack, sp defence, speed, type [fire, water, grass, normal], level

int[][] pokemon = new int[][] {
    //charmander
    {282, 134, 108, 156, 122, 166, 1, 100} , 
    //squirtle
    {288, 118, 166, 122, 144, 108, 2, 100} ,
    //bulbasaur
    {290, 118, 118, 166, 166, 108, 3, 100} ,
    //rattata
    {252, 132, 86, 80, 86, 178, 4, 100} };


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
    
    textSize(32);
    fill(#F214EF);
    fullScreen();
    textAlign(CENTER);
}

void playerText(int playerX) {
    text("Player" + playerX, displayWidth / 2, displayHeight / 2 - 40);
}

void draw() {
    if (!gameFinished) {
        background(255);
        if (pickPokemon) {
            if (player1Picking) {
                playerText(1);
            }
            else{
                playerText(2);
            }
            text("What pokemon do u wanna use?\nCharmander (1), Squirtle (2), Bulbasaur (3), Rattata (4)", displayWidth / 2, displayHeight / 2);
        }
        
        if (pickAttack) {
            if (player1Picking) {
                playerText(1);
            }
            else{
                playerText(2);
            }
            text("What move do u wanna use?\nEmber (1), Water gun (2), Wine whip (3), tackle (4)", displayWidth / 2, displayHeight / 2);
        }
        
        if (pokemonPicked) {
            text(player1HP, 400, displayHeight - 170);
            text(player2HP, displayWidth - 400 - pokemonImage[player2PokemonPicked].width * scale, 170 + pokemonImage[player2PokemonPicked].height * scale);
            if (player1MovePicked != 4) {
                image(pokemonImage[player1PokemonPicked], 400, displayHeight - pokemonImage[player1PokemonPicked].height * scale - 170, pokemonImage[player1PokemonPicked].width * scale, pokemonImage[player1PokemonPicked].height * scale);
            } else {
                //while tackle animation is on, move player 1 pokemon towards player 2 for tackle
                
                //temporary
                image(pokemonImage[player1PokemonPicked], 400, displayHeight - pokemonImage[player1PokemonPicked].height * scale - 170, pokemonImage[player1PokemonPicked].width * scale, pokemonImage[player1PokemonPicked].height * scale);
            }
            if (player2MovePicked != 4) {
                image(pokemonImage[player2PokemonPicked], displayWidth - 400 - pokemonImage[player2PokemonPicked].width * scale, 170, pokemonImage[player2PokemonPicked].width * scale, pokemonImage[player2PokemonPicked].height * scale);
            } else {
                //while tackle animation is on, move player 2 pokemon towards player 1 for tackle
                
                //temporary
                image(pokemonImage[player2PokemonPicked], displayWidth - 400 - pokemonImage[player2PokemonPicked].width * scale, 170, pokemonImage[player2PokemonPicked].width * scale, pokemonImage[player2PokemonPicked].height * scale);
            }
        }
        
        if (pokemonPicked) {
            
            if (player1HP <= 0) {
                endGame(1);
            } else if (player2HP <= 0) {
                endGame(2);
            }
        }
    }
}


float attack(int attackerPokemon, int attackerMove, int defenderPokemon) {
    
    /*
    make variables reliand on stats / moves
    check ifattackStat is physical or special
    */
    int power = moves[attackerMove][0];
    int attackStat;
    int defenceStat;
    int type2 = 1;
    int level = pokemon[attackerPokemon][7];
    float stab;
    float type1 = typeChart[moves[attackerMove][1] - 1][pokemon[defenderPokemon][6] - 1];
    
    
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
    
    
    damage = (((((((int(random(100)) ==  10) ? 4 : 2) * level) / 5) + 2) * power * ((float)attackStat / defenceStat) / 50) + 2) * stab * type1 * type2;
    
    return damage;
}

void endRound() {
    player1Picking = true;
    pickAttack = true;
    fighting = false;
}

void endGame(int playerX) {
    background(255);
    text("player" + playerX + " has won\nWanna play again? Yes (1), No (2)", displayWidth / 2, displayHeight / 2);
    gameFinished = true;
}

void keyPressed() {
    if (key >= '0' && key <= '9' && !fighting) {
        if (!gameFinished) {
            if (pickPokemon) {
                if (player1Picking) {
                    player1PokemonPicked = key - '1';
                    player1Picking = false;
                    player1HP = pokemon[player1PokemonPicked][0];
                } else {
                    player2PokemonPicked = key - '1';
                    pickPokemon = false;
                    player1Picking = true;
                    pickAttack = true;
                    player2HP = pokemon[player2PokemonPicked][0];
                    pokemonPicked = true;
                }
            }  
            else if (pickAttack) {
                if (player1Picking) {
                    player1MovePicked = key - '1';
                    player1Picking = false;
                } else {
                    player2MovePicked = key - '1';
                    fighting = true;
                    pickAttack = false;
                    movePicked = true;
                    if (pokemon[player1PokemonPicked][5] > pokemon[player2PokemonPicked][5]) {
                        player2HP -= int(attack(player1PokemonPicked, player1MovePicked, player2PokemonPicked));
                        if (player2HP > 0) {
                            player1HP -= int(attack(player2PokemonPicked, player2MovePicked, player1PokemonPicked));
                        }
                    } else if (pokemon[player2PokemonPicked][5] > pokemon[player1PokemonPicked][5]) {
                        player1HP -= int(attack(player2PokemonPicked, player2MovePicked, player1PokemonPicked));
                        if (player1HP > 0) {
                            player2HP -= int(attack(player1PokemonPicked, player1MovePicked, player2PokemonPicked));
                        }
                        
                    }   else {
                        if (int(random(2)) == 1) {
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
                    }
                    endRound();         
                }
                
            }  
        } else {
            if (key == '1') {
                gameFinished = false;
                fighting = false;
                pickPokemon = true;
                pickAttack = false;
                player1Picking = true;
                pokemonPicked = false;
                movePicked = false;
            } else if (key == '2') {
                exit();
            }
        }
    }
}
