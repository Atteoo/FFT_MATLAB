clear;

raw_data = textread('data.txt', '%f'); 
data_mean = mean(raw_data); 

zeroOffSetData = raw_data - data_mean; %removing DC bias
fft_results = fft(zeroOffSetData);
magnitude = abs(fft_results);

Fs = 11060; %sampling freq
N = length(raw_data); %amount of samples in data

f = ((0:1/N:1-1/N)*Fs);
plot(f, magnitude*2/N); %plot the scaled Fourier-transformed signal
xlim([0 100])
title('Fourier-transformed signal')
xlabel('frequency')
ylabel('magnitude')

%OPTION TO PLOT RAW SIGNAL AS FUNCTION OF TIME

% t = (0:N-1) / Fs;
% plot(t, raw_data);
% xlim([0 0.3])
% title('raw signal as function of time');
% xlabel('time')
% ylabel('amplitude')
% yline(0.3, '--r', 'y=0.3');


