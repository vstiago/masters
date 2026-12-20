set   autoscale                        # scale axes automatically
set grid 
unset log                              # remove any log-scaling
unset label                            # remove any previous labels
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set y2tic auto                          # set ytics automatically

#set xrange [0:13] noreverse nowriteback
#set x2range [1.8:10] noreverse nowriteback

set yrange [59.5:63.5] 
set y2range [0:1.2] 

set xlabel "Tempo (s)"
set ylabel "Freqüência (Hz)"
#set y2label "Aptidao" 

plot   	    "../data/dados_b.txt" using 1:5 title 'Frequência' with lines axes x1y1
replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:2 title 'AEMT+Ampl' with lines axes x1y1
#replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:6 title 'AEMT-A' with lines axes x1y1
#replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:10 title 'AEMT-B' with lines axes x1y1
#replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:14 title 'AEMT-C' with lines axes x1y1
#replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:18 title 'AEMT-Soma' with lines axes x1y1
#replot   	"../data/dados_b.txtA.mif.resp.txt" using 1:3 title 'Amplitude' with lines axes x1y2

#pause -1 "Continuar ?"

set terminal png
set output '../png/dadosB.png'
replot


pause -1 "Continuar ?"
