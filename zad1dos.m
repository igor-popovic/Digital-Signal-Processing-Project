P = mod(285,4)+4;
Q = mod(2+8+5,4);
R = mod(0285+2022,3);
S = mod(285,3);

%% inicijalizacija x i y

N=P+2;

n=0:N-1;

x = 2.^n;
y = n-P/2;

for i = 1:floor(P/2)
    x(i) = sin(i-1) + 2*cos(2*i-2) + P/2;
    y(i) = (-1).^(i-1) + mod(i-1,2);
end

for i = P+1:N
    x(i) = 0;
    y(i) = 0;
end

figure(1)
subplot(211);
    stem(n,x);
    xlabel('n'); ylabel('x[n]');
subplot(212);
    stem(n,y);
    xlabel('n'); ylabel('y[n]');

%% ciklicna konvolucija

z=zeros(1,N);

for k=0:N-1
    for m=1:N
        z(k+1)=z(k+1)+x(m)*y(mod(k+1-m,N)+1);
    end
end

z1 = cconv(x,y,N);

figure(2)
    stem(n,z);
    hold on;
    stem(n,z1);
    xlabel('n'); ylabel('z[n] i z1[n]');
    legend('z' ,'z1');


%% linearna konvolucija

zl = zeros(1, 2*N - 1); 

    for n = 1:(2*N - 1)
        for k = 1:N
            j = n - k + 1;
            if j >= 1 && j <= N
                zl(n) = zl(n) + x(k) * y(j);
            end
        end
    end

zl1 = conv(x,y);

figure(3)
    stem(0:length(zl)-1, zl); 
    hold on;
    stem(0:length(zl1)-1, zl1);
    xlabel('n'); ylabel('zl[n] i zl1[n]');
    legend('zl', 'zl1');


NN = 2*N - 1;
xn = [x, zeros(1, NN - N)];
yn = [y, zeros(1, NN - N)];

for i = N+1:NN
    xn(i) = 0;
    yn(i) = 0;
end

zc = zeros(1, NN);
for k=0:NN-1
    for m=1:NN
        zc(k+1)=zc(k+1)+xn(m)*yn(mod(k+1-m,NN)+1);
    end
end


nn = 0:NN-1;
figure(4)
subplot(2,1,1);
stem(nn, zl); xlabel('n'); ylabel('zl[n]');
title('Linearna konvolucija');

subplot(2,1,2);
stem(nn, zc); xlabel('n'); ylabel('zc[n]');
title('Ciklična konvolucija');
