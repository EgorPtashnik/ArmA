//Cinema borders
[0, 0.5, false, true] call BIS_fnc_cinemaBorder;

//Disable radio, environment, chat, sentences
enableRadio false;
enableEnvironment false;
enableSentences false;
showChat false;

// //Disable sounds, speech, music
0 fadeSound 0;
0 fadeSpeech 0;
0 fadeMusic 0;

// //Black screen on start...
cutText ["", "BLACK IN", 999];

// //And fade in after 2 seconds
sleep 2;
0 cutText ["", "BLACK IN", 3];

// //Enable radio, environment, chat, sentences
enableRadio true;
enableEnvironment true;
enableSentences true;
showChat true;

// //Enable sounds, speech, music
3 fadeSound 1;
3 fadeSpeech 1;
3 fadeMusic 1;

// //Start music
sleep 2;
playMusic "CUP_A1_S_Bells";
[1, 1.5, false, true] call BIS_fnc_cinemaBorder;

sleep 5;
