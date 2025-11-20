P = mod(285,4)+4;
Q = mod(2+8+5,4);
R = mod(0285+2022,3);
S = mod(285,3);

flauta = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 2\Q3\flauta_4.wav";
klavir = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 2\Q3\klavir_4.wav";
truba = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 2\Q3\truba_4.wav";
violina = "C:\Users\Korisnik\Desktop\DOS domaci\Zadatak 2\Q3\violina_4.wav";


%% flauta

[xf,Fsf] = audioread(flauta);

tf=0:1/Fsf:(length(xf)-1)/Fsf;

figure(1)
plot(tf, xf);
grid on;
ylabel('x(t)');
xlabel('t');
title('flauta');

%% klavir

[xk,Fsk] = audioread(klavir);

tk=0:1/Fsk:(length(xk)-1)/Fsk;

figure(2)
plot(tk, xk);
grid on;
ylabel('x(t)');
xlabel('t');
title('klavir');

%% truba

[xt,Fst] = audioread(truba);

tt=0:1/Fst:(length(xt)-1)/Fst;

figure(3)
plot(tt, xt);
grid on;
ylabel('x(t)');
xlabel('t');
title('truba');

%% violina

[xv,Fsv] = audioread(violina);

tv=0:1/Fsv:(length(xv)-1)/Fsv;

figure(4)
plot(tv, xv);
grid on;
ylabel('x(t)');
xlabel('t');
title('violina');

%% amplitudske i fazne karakteristike

%flauta
Nf = 2^nextpow2(length(xf));
Xf=fft(xf,Nf)/length(xf);

f1f=0:Fsf/Nf:Fsf/2;
X1f=abs(Xf(1:Nf/2+1));
X1f(2:Nf/2+1) = 2*X1f(2:Nf/2+1);
Xphasef = unwrap(angle(Xf(1:Nf/2+1)));


% klavir
Nk = 2^nextpow2(length(xk));
Xk=fft(xk,Nk)/length(xk);

f1k=0:Fsk/Nk:Fsk/2;
X1k=abs(Xk(1:Nk/2+1));
X1k(2:Nk/2+1) = 2*X1k(2:Nk/2+1);
Xphasek = unwrap(angle(Xk(1:Nk/2+1)));


%truba
Nt = 2^nextpow2(length(xt));
Xt=fft(xt,Nt)/length(xt);

f1t=0:Fst/Nt:Fst/2;
X1t=abs(Xt(1:Nt/2+1));
X1t(2:Nt/2+1) = 2*X1t(2:Nt/2+1);
Xphaset = unwrap(angle(Xt(1:Nt/2+1)));


%violina
Nv = 2^nextpow2(length(xv));
Xv=fft(xv,Nv)/length(xv);

f1v=0:Fsv/Nv:Fsv/2;
X1v=abs(Xv(1:Nv/2+1));
X1v(2:Nv/2+1) = 2*X1v(2:Nv/2+1);
Xphasev = unwrap(angle(Xv(1:Nv/2+1)));


%% amplitudske karakteristike

figure(5)
subplot(4,1,1);
plot(f1f,X1f);
title("amplitudska frekvencijska karakteristika flaute");
xlabel("f[Hz]"); ylabel('|Xf(f)|');
grid on; 
subplot(4,1,2);
plot(f1k,X1k);
title("amplitudska frekvencijska karakteristika klavira");
xlabel("f[Hz]"); ylabel('|Xk(f)|');
grid on;
subplot(4,1,3);
plot(f1t,X1t);
title("amplitudska frekvencijska karakteristika trube");
xlabel("f[Hz]"); ylabel('|Xt(f)|');
grid on;
subplot(4,1,4)
plot(f1v,X1v);
title("amplitudska frekvencijska karakteristika violine");
xlabel("f[Hz]"); ylabel('|Xv(f)|');
grid on;

%% fazne karakteristike

figure(6)
subplot(4,1,1);
plot(f1f,Xphasef);
title("fazna frekvencijska karakteristika flaute");
xlabel("f[Hz]"); ylabel('arg{Xf(f)}');
grid on;
subplot(4,1,2);
plot(f1k,Xphasek);
title("fazna frekvencijska karakteristika klavira");
xlabel("f[Hz]"); ylabel('arg{Xk(f)}');
grid on;
subplot(4,1,3);
plot(f1t,Xphaset);
title("fazna frekvencijska karakteristika trube");
xlabel("f[Hz]"); ylabel('arg{Xt(f)}');
grid on;
subplot(4,1,4)
plot(f1v,Xphasev);
title("fazna frekvencijska karakteristika violine");
xlabel("f[Hz]"); ylabel('arg{Xv(f)}');
grid on;

%% peakovi

[peaksf, locsf] = findpeaks(X1f, 'MinPeakHeight', 0.2 * max(X1f));
f_peakaf = f1f(locsf(1));

[peaksk, locsk] = findpeaks(X1k, 'MinPeakHeight', 0.2 * max(X1k));
f_peakak = f1f(locsk(1));

[peakst, locst] = findpeaks(X1t, 'MinPeakHeight', 0.2 * max(X1t));
f_peakat = f1f(locst(1));

[peaksv, locsv] = findpeaks(X1v, 'MinPeakHeight', 0.5 * max(X1v));
f_peakav = f1f(locsv(1));


%% srednji razmak za flautu

f_peaks = f1f(locsf);          
n = length(f_peaks);

suma = 0;

for i = 1:n-1
    suma = suma + (f_peaks(i+1) - f_peaks(i));
end

razmak = suma / (n - 1);  


%% peakovi odokativno

pv = 385;
pt = 784.5;
pf = 260;

