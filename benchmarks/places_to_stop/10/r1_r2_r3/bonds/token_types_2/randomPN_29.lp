%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t0,a1).
ptarc(p3,t1,a1).
ptarc(p4,t3,a1).
ptarc(p5,t5,a1).
ptarc(p6,t6,a1).
ptarcb(p6,t6,a0,a1).
ptarc(p7,t4,a1).
ptarc(p8,t7,a1).
ptarc(p9,t8,a1).
tparc(t0,p9,a1).
tparc(t1,p4,a1).
tparc(t2,p3,a1).
tparc(t3,p2,a1).
tparc(t4,p1,a1).
tparc(t5,p6,a1).
tparc(t6,p8,a1).
tparcb(t6,p8,a0,a1).
tparc(t7,p7,a1).
tparc(t8,p5,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p6,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
