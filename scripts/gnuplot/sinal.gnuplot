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
set y2range [0:1.2] 

set xlabel "Tempo (s)"
set ylabel "Freqüência (Hz)"
#set y2label "Aptidao" 

plot   			"../data/sinal.mif.resp.txt" using 1:2 title 'AG' with lines axes x1y1
replot   	    "../data/atp.txt" using 1:2 title 'ATP' with lines axes x1y1
replot   	    "../data/rele81.txt" using 1:2 title 'Relé' with lines axes x1y1

#	replot   	"../data/sinal.mif.resp.txt" using 1:3 title 'Amplitude' with lines axes x1y2

#replot   	"../data/sinal.mif.resp.txt" using 1:6 title '-Inercia' with lines axes x1y1
#replot   	"../data/sinal.mif.resp.txt" using 1:7 title '+Inercia' with lines axes x1y1

pause -1 "Continuar ?"

set terminal png
set output '../png/sinal.png'
replot
