
% the program runs the simulation of the chemical network
% 
%       x' = s r(x) + u
%
%       with r(x) mass action kinetics r(x) = k.*exp(R*log(x))
%
%       where R is the negative part of S' S' = P - N  P,N \geq 0
%       elementwise
%
cycle_data


% x_0=[];
% for i=1:4
% v=rand(2,1);
% v=v/sum(v);
% x_0=[x_0;v];
% end
x=x_0;
x_plot=x;
r_plot=k.*exp(R*log(x));
t_plot=0;
x_plot=x;
for t=tau:tau:T
    r=k.*exp(R*log(x));
    f=S*r + u;
    x=x+tau*f;
    x_plot=[x_plot x];
    r_plot=[r_plot r];
    t_plot=[t_plot t];
end
[x_0 x]
plot(t_plot,x_plot)
grid
xlabel('Time')
ylabel('Concentrations')
figure
plot(t_plot,r_plot)
grid
xlabel('Time')
ylabel('Reactions')
 x
 r