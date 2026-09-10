%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t0,a0).
ptarc(p3,t8,a0).
ptarc(p4,t5,a1).
ptarc(p5,t4,a1).
ptarc(p6,t3,a1).
ptarc(p7,t6,a0).
ptarc(p8,t1,a1).
ptarcb(p8,t1,a0,a1).
ptarc(p9,t2,a0).
tparc(t0,p7,a0).
tparc(t1,p4,a1).
tparcb(t1,p4,a0,a1).
tparc(t2,p1,a0).
tparc(t3,p5,a1).
tparc(t4,p2,a1).
tparc(t5,p6,a1).
tparc(t6,p3,a0).
tparc(t7,p8,a0).
tparc(t8,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p8,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
