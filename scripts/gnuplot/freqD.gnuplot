set   autoscale                        # scale axes automatically
set grid 
unset log                              # remove any log-scaling
unset label                            # remove any previous labels
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set y2tic auto                          # set ytics automatically

#set xrange [0:13] noreverse nowriteback
#set x2range [1.8:10] noreverse nowriteback

set yrange [58:62] 
#set y2range [0:200] 
set y2range [0:1.2] 


set xlabel "Tempo (s)"
set ylabel "Frequência (Hz)"
#set y2label "Aptidao" 

plot   	    "../data/dados_d.txt" using 1:5 title 'Frequência' with lines axes x1y1
replot   	"../data/dados_d.txtA.mif.resp.txt" using 1:2 title 'AEMT' with lines axes x1y1
#replot   	"../data/dados_d.txtB.mif.resp.txt" using 1:2 title 'Fase B' with lines axes x1y1
#replot   	"../data/dados_d.txtC.mif.resp.txt" using 1:2 title 'Fase C' with lines axes x1y1

#replot   	"../data/dados_d.txtB.mif.resp.txt" using 1:3 title 'Amplitude' with lines axes x1y2

#pause -1 "Continuar ?"

set terminal png
set output '../png/dadosD.png'
replot
