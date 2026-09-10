%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a0).
ptarc(p2,t4,a0).
ptarcb(p2,t4,a0,a1).
ptarc(p3,t2,a0).
ptarc(p4,t7,a1).
ptarc(p5,t0,a0).
ptarc(p6,t1,a0).
ptarc(p7,t6,a0).
ptarc(p8,t3,a0).
ptarc(p9,t8,a0).
tparc(t0,p9,a0).
tparc(t1,p3,a0).
tparc(t2,p2,a0).
tparc(t3,p7,a0).
tparc(t4,p5,a0).
tparcb(t4,p5,a0,a1).
tparc(t5,p6,a0).
tparc(t6,p1,a0).
tparc(t7,p8,a1).
tparc(t8,p4,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
