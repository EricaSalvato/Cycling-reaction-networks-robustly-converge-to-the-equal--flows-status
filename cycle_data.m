

%       the program has the data for the simulation of the chemical network
% 
%       x' = s r(x) + u
%
%       with r(x) mass action kinetics r(x) = k.*exp(R*log(x))
%
%       where R is the negative part of S' S' = P - N  P,N \geq 0
%       elementwise
%
%       Data
%             S stoychiometric matrix
%             u input flows
%             k constants of the polynomial kinetics  k_h x_i x_j
%             x_0  initial concentration vector
%

%          Current data set
%
%          Data set 1; degradations at external nodes
%          Data set 2: no degradations at external nodes
%          Data set 3:   example in the paper
%          Data set 4:  example in the paper with no external degradation
%          Data set 5:  counterexample non uniqueness of the equilibrium no inputs
%          Data set 6:  counterexample non uniqueness of the equilibrium one input
%
%
 



clear
close all
T=99.99;
tau=0.01;

Data_set=2;


%Data set 1; degradations at external nodes
if Data_set==1
S=[-1  0  -1 0 0 0  0;
  0  -1  0  -1 0 0 0 ; 
  0  0  1 0  -1 0 0 ;
  0  0  -1   0 0 1 0;
  0  0  0  0 1  -1 0; 
  0  0  0  0 1 0  -1;   
  0  0  0   1 -1  0 0; 
  0  0  0  -1  0 0 1];

 [n,m]=size(S);
 k=rand(m,1);
 R= -min(0,S');
 u=1*[2 1   0 0 0  0  0  0]';
x_0=rand(n,1);
end

%
%Data set 2: no degradations at external nodes
if Data_set==2

S=[-1  0  -1 0 0 0  0;
  0  -1  0  -1 0 0 0 ; 
  0  0  1 0  -1 0 0 ;
  0  0  -1   0 0 1 0;
  0  0  0  0 1  -1 0; 
  0  0  0  0 1 0  -1;   
  0  0  0   1 -1  0 0; 
  0  0  0  -1  0 0 1];
 u=1*[2 1   0 0 0  0  0  0]';     %large input both external buffers are unbounded
 %u=0.1*[2 1   0 0 0  0  0  0]';   %small input one external buffers is unbounded
 %
[n,m]=size(S);
k=rand(m,1);
 k(1)=0;
 k(2)=0;
R= -min(0,S');
 x_0=ones(n,1);
end


if Data_set==3
%
%Data set 3:   example in the paper 

S=[
   1  0  -1   0  0  0  0;
   0  1   0  -1  0  0  0 ;
   0  0  -1   0  1  0  0;
   0  0  0   -1  0  0  1;
   0  0  1    0  0 -1  0; 
   0  0  0    0 -1  1  0;   
   0  0  0    0  0  1 -1; 
   0  0  0    1  0 -1  0 
  ]
 u=1*[2 1   0 0 0  0  0  0]';
[n,m]=size(S);
k=rand(m,1);
R= -min(0,S');
 x_0=rand(n,1);
end

 %Data set 4:  example in the paper with no external degradation
 if Data_set==4
% 
S=[
   1  0  -1   0  0  0  0;
   0  1   0  -1  0  0  0 ;
   0  0  -1   0  1  0  0;
   0  0  0   -1  0  0  1;
   0  0  1    0  0 -1  0; 
   0  0  0    0 -1  1  0;   
   0  0  0    0  0  1 -1; 
   0  0  0    1  0 -1  0 
  ]
 u=1*[2 1   0 0 0  0  0  0]';
[n,m]=size(S);
k=rand(m,1);
 k(1)=0;
 k(2)=0;
R= -min(0,S');
 x_0=rand(n,1);
 end

 %Data set 5:  counterexample non uniqueness of the equilibrium no inputs
  if Data_set==5
S=[-1 -1 0 0 1 0 0 1; -1 -1 0 0 0 1 1 0; 0 0 -1 -1 0 1 1 0; 0 0 -1 -1 1 0 0 1]'
u=zeros(8,1);
[n,m]=size(S);
k=rand(m,1);
R= -min(0,S');
 x_0=rand(n,1);
  end


 %Data set 6:  counterexample non uniqueness of the equilibrium one input
 %u_9
  if Data_set==6 
S=[-1 0 0 0 0 0 0 0 0; -1 -1 0 0 1 0 0 1 -1; -1 -1 0 0 0 1 1 0 0; 0 0 -1 -1 0 1 1 0 0; 0 0 -1 -1 1 0 0 1 0]'
u=zeros(9,1);
u(1)=1;
[n,m]=size(S);
k=rand(m,1);
R= -min(0,S');
 x_0=rand(n,1);
  end

