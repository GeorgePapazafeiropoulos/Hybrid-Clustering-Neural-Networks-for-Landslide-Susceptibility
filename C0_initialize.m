clear all
clc
close all
S = mfilename('fullpath');
f = filesep;
ind=strfind(S,f);
S1=S(1:ind(end)-1);
addpath(genpath(S1))
cd(S1)
%dbclear if error
%warning off
format long g
%dbclear if naninf
fclose all;


