
function XP =BallSphere(input)
global   m M  g a b c d
%% Definisco gli ingressi
Tx=input(1);
Ty=input(2);

%% Definisco le variabili di stato
Tetax=input(3);
Tetay=input(4);
%Rappresento l'equazione di sistema
M=[a   b   0    0;
   c   d   0    0;
   0    0  a    b;
   0    0  c    d];
G=[-m*g*sin(Tetax);
      0;
      -m*g*sin(Tetay);
      0];
  T=[ 0;
      Tx;
      0;
      Ty];
 q=inv(M)*(T-G);
 
%% Definisco la ISU  
XP=q;




