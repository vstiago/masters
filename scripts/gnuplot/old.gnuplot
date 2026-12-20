# 
set   autoscale                        # scale axes automatically
set grid 
unset log                              # remove any log-scaling
unset label                            # remove any previous labels
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set y2tic auto                          # set ytics automatically

#set xrange [1.8:10] noreverse nowriteback
#set x2range [1.8:10] noreverse nowriteback

#set yrange [59.4:60.5] 

set xlabel "Tempo (s)"
set ylabel "Freqüência (Hz)"
#set y2label "Amplitude" 


plot   	    "saida2.txt" using 1:2 title 'AG' with lines axes x1y1

#replot   	    "saida2.txt" using 1:3 title 'Amplitude' with lines axes x1y2
replot   	    "atp.txt" using 1:2 title 'ATP' with lines axes x1y1

#replot   	"error.txt" using 1:2 title 'ATP' with lines axes x1y1

replot   	"rele81.txt" using 1:2 title 'Relé 81' with lines axes x1y1

#replot 		"error.txt" using ($1):(abs( ($3 - $2)*100/$2 )) title 'Erro (%)' with lines axes x2y2
#replot 		"error.txt" using ($1):(abs( ($4 - $2)*100/$2 )) title 'Erro (%)' with lines axes x2y2

pause -1 "Continuar ?"
