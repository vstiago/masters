set   autoscale                        # scale axes automatically
set grid 
unset log                              # remove any log-scaling
unset label                            # remove any previous labels
set xtic auto                          # set xtics automatically
set ytic auto                          # set ytics automatically
set y2tic auto                          # set ytics automatically

set xrange [0:0.05] noreverse nowriteback
#set x2range [1.8:10] noreverse nowriteback

set yrange [-1.3:1.3] 

set xlabel "Time (s)"
set ylabel "Magnitude (p.u.)"

f(x) = sin(2*pi*60*x)
g(x) = sin(2*pi*60*x+2*pi/3)
h(x) = sin(2*pi*60*x+4*pi/3)
# Plot
#plot f(x) title 'Fase A' with lines linestyle 1, \
#     g(x) title 'Fase B' with lines linestyle 2, \
#	 h(x) title 'Fase C' with lines linestyle 3

	
plot '..\data\dados_A.txt' u 1:(($2)/10000 ) title 'Phase A' w linespoints lt 1 pt 10 ps variable, \
	 '..\data\dados_A.txt' u 1:(($3)/10000 ) title 'Phase B' w linespoints lt 2 pt 10 ps variable, \
	 '..\data\dados_A.txt' u 1:(($4)/10000 ) title 'Phase C' w linespoints lt 3 pt 10 ps variable


pause -1 "Continuar ?"

set terminal png
set output 'janela_deslizante.png'
replot
