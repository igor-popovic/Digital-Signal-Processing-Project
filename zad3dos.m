P = mod(285,4)+4;
Q = mod(2+8+5,4);
R = mod(0285+2022,3);
S = mod(285,3);

Rp = 2;
Rs = 40;

forgump1 = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 3\Zasumljeni 1\forrest_gump_zasumljen1.wav";
forgump2 = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 3\Zasumljeni 2\forrest_gump_zasumljen2.wav";

%% vremenski oblik

[x1,Fs1] = audioread(forgump1);

t1=0:1/Fs1:(length(x1)-1)/Fs1;

figure(1)
plot(t1, x1);
grid on;
ylabel('x(t)');
xlabel('t');
title('zasumljeni forest gump 1');


[x2,Fs2] = audioread(forgump2);

t2=0:1/Fs2:(length(x2)-1)/Fs2;

figure(2)
plot(t2, x2);
grid on;
ylabel('x(t)');
xlabel('t');
title('zasumljeni forest gump 2');



%% amplitudni spektar prvog signala


N1 = 2^nextpow2(length(x1));
X1=fft(x1,N1)/length(x1);

f1=0:Fs1/N1:Fs1/2;
X1=abs(X1(1:N1/2+1));
X1(2:N1/2+1) = 2*X1(2:N1/2+1);
Xphase1 = unwrap(angle(X1(1:N1/2+1)));

figure(3)
plot(f1,X1);
title("amplitudska frekvencijska karakteristika prvog zasumljenog signala");
xlabel("f[Hz]"); ylabel('|X1(f)|');
grid on;

%% IIR Cebisevljev filtar 1 za prvi signal

fnoise11=3000;
fnoise12=5000;
bw=100;

Ws1 = [(fnoise11 - bw/4), (fnoise11 + bw/4)] / (Fs1/2);
Wp1 = [(fnoise11 - bw*2), (fnoise11 + bw*2)] / (Fs1/2);


[n1, Wn1] = cheb1ord(Wp1, Ws1, Rp, Rs);
[b1, a1] = cheby1(n1, Rp, Wn1, 'stop');
[h1, w1] = freqz(b1, a1, N1/2+1);

figure(4)
hold on;
plot(w1, 20*log10(abs(h1)));
xlabel('Omega');
title('Amplitudska karakteristika filtra za ucestanost 3000');

Ws2 = [(fnoise12 - bw/4), (fnoise12 + bw/4)] / (Fs1/2);
Wp2 = [(fnoise12 - bw*2), (fnoise12 + bw*2)] / (Fs1/2);

[n2, Wn2] = cheb1ord(Wp2, Ws2, Rp, Rs);
[b2, a2] = cheby1(n2, Rp, Wn2, 'stop');
[h2, w2] = freqz(b2, a2, N1/2+1);

figure(5)
hold on;
plot(w2, 20*log10(abs(h2)));
xlabel('Omega');
title('Amplitudska karakteristika filtra za ucestanost 5000');


y1 = filter(b1,a1,x1);
Y1 = fft(y1, N1)/length(y1);
Y1 = abs(Y1(1:N1/2+1));
Y1(2:N1/2+1) = 2*Y1(2:N1/2+1);

y=filter(b2,a2,filter(b1,a1,x1));
Y = fft(y, N1)/length(y);
Y = abs(Y(1:N1/2+1));
Y(2:N1/2+1) = 2*Y(2:N1/2+1);


y2=filter(b2,a2,x1);
Y2 = fft(y2, N1)/length(y2);
Y2 = abs(Y2(1:N1/2+1));
Y2(2:N1/2+1) = 2*Y2(2:N1/2+1);

figure(6)
subplot (3,1,1)
    plot(w1, X1);
    hold on;
    plot(w1, Y1);
    xlabel('Omega'); ylabel('X1 i Y1');
    title('Amplitudska karakteristika'); legend('ulazni signal', 'izlazni signal Y1');
subplot(3,1,2)
    plot(w2, X1);
    hold on;
    plot(w2, Y2);
    xlabel('Omega'); ylabel('X1 i Y2');
    title('Amplitudska karakteristika'); legend('ulazni signal', 'izlazni signal Y2');
subplot(3,1,3)
    plot(w2, X1);
    hold on;
    plot(w2, Y);
    xlabel('Omega'); ylabel('X1 i Y');
    title('Amplitudska karakteristika'); legend('ulazni signal', 'izlazni signal Y');

figure(7)
    plot(t1, x1);
    hold on;
    plot(t1, y);
    xlabel('t');
    title('Vremenski oblik prije i posle filtriranja');
    legend('Zasumljeni signal', 'Filtrirani signal');
    grid on;


    
%% preslusavanje isfiltriranog signala

audiowrite('isfiltriran1.wav', y, Fs1);
%sound(y, Fs1);


%% Amplitudska i fazna karakteristika drugog signala

N2 = 2^nextpow2(length(x2));
X2=fft(x2,N2)/length(x2);

f2=0:Fs2/N2:Fs2/2;
X2=abs(X2(1:N2/2+1));
X2(2:N2/2+1) = 2*X2(2:N2/2+1);
Xphase2 = unwrap(angle(X2(1:N2/2+1)));

figure(8)
plot(f2,X2);
title("amplitudska frekvencijska karakteristika drugog zasumljenog signala");
xlabel("f[Hz]"); ylabel('|X2(f)|');
grid on;



Wp3a = 2000*2*pi; 
Ws3a = 2200*2*pi;   

[n3, Wn3a] = cheb1ord(Wp3a, Ws3a, Rp, Rs, 's');
[b3, a3] = cheby1(n3, Rp, Wp3a, 's');
[h3a, w3a] = freqs(b3, a3, N2/2+1);

[b3z, a3z] = bilinear(b3,a3, Fs2);
[hz, wz] = freqz(b3z, a3z, N2/2+1, Fs2);
y3 = filter(b3z,a3z, x2);

figure(9)
plot(w3a / (2*pi), 20*log10(abs(h3a)));
hold on;
plot(wz, 20*log10(abs(hz)));
xlabel('frekvencija');
title('Amplitudske karakteristike analognog i diskretizovanog filtra');
legend('Analogni', 'Diskretizovani');
grid on;



Y3 = fft(y3, N2) / length(y3);
Y3 = abs(Y3(1:N2/2+1));
Y3(2:N2/2+1) = 2 * Y3(2:N2/2+1);

figure(10)
plot(f2, X2); 
hold on;
plot(f2, Y3);
xlabel('frekvencija');
title('Amplitudski spektar prije i posle filtriranja');
legend('Prije filtriranja', 'Posle filtriranja');
grid on;



figure(11)
plot(t2, x2);
hold on;
plot(t2, y3);
xlabel('t');
title('Vremenski oblik prije i posle filtriranja');
legend('Zasumljeni signal', 'Filtrirani signal');
grid on;

audiowrite('isfiltriran2.wav', y3, Fs2);
%sound(y3, Fs2);




