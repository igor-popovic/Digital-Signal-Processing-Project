P = mod(285,4)+4;
Q = mod(2+8+5,4);
R = mod(0285+2022,3);
S = mod(285,3);


flauta = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 2\Q3\flauta_4.wav";

[xf,Fsf] = audioread(flauta);

tf=0:1/Fsf:(length(xf)-1)/Fsf;

Nf = 2^nextpow2(length(xf));
Xf=fft(xf,Nf)/length(xf);

f1f=0:Fsf/Nf:Fsf/2;
X1f=abs(Xf(1:Nf/2+1));
X1f(2:Nf/2+1) = 2*X1f(2:Nf/2+1);
Xphasef = unwrap(angle(Xf(1:Nf/2+1)));


[fpeaks, locs] = findpeaks(X1f, 'MinPeakHeight', 0.2 * max(X1f));
f_peak = f1f(locs(1)); 
disp(f_peak);

n = 60;
window = blackman(n+1);
Wn = 280 / (Fsf/2);
b=fir1(n, Wn, window);
a=1;
[hz, fz] = freqz(b,a,Nf/2+1, Fsf);

figure(1)
subplot(211)
    stem(window);
    xlabel('n');
    title('Prozorska funkcija');
subplot(212)
    plot(fz, 20*log10(abs(hz)));
    xlabel('f');
    title('FIR filtar, Blackman window');



y = filter(b,a,xf);
Y = fft(y, Nf)/length(y);
Y = abs(Y(1:Nf/2+1));
Y(2:Nf/2+1) = 2*Y(2:Nf/2+1);


figure(2)
subplot(2,2, [1,2])
    plot(f1f, X1f);
    hold on;
    plot(f1f, Y);
    xlabel('f'); ylabel('X1f i Y');
    title('Amplitudska karakteristika'); legend('ulazni signal', 'izlazni signal Y');
subplot(2,2,3)
    plot(tf,xf);
    hold on;
    xlabel('t'); ylabel('x(t)');
    title('Ulazni signal');
subplot(2,2,4)
    plot(tf,y);
    xlabel('t'); ylabel('y(t)');
    title('izlazni signal');


    
    
    
%% zamjena ucestanosti

xz = y(1:30:end);
Fsz=Fsf/30;

Nz = 2^nextpow2(length(xz));
Xz = fft(xz, Nz) / length(xz);
Xz = abs(Xz(1:Nz/2+1));
Xz(2:Nz/2+1) = 2 * Xz(2:Nz/2+1);
fz=0:Fsz/Nz:Fsz/2;

figure(3);
plot(fz, Xz);
xlabel('f');
ylabel('|X(jf)|');
title('Amplitudska karakteristika signala nakon zamjene ucestanosti');




