%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a1).
ptarc(p2,t5,a1).
ptarc(p3,t0,a0).
ptarc(p4,t4,a1).
ptarc(p5,t6,a1).
ptarc(p6,t2,a1).
ptarc(p7,t1,a0).
ptarcb(p7,t1,a0,a1).
ptarc(p8,t7,a0).
ptarc(p9,t8,a1).
tparc(t0,p1,a0).
tparc(t1,p8,a0).
tparcb(t1,p8,a0,a1).
tparc(t2,p3,a1).
tparc(t3,p4,a1).
tparc(t4,p5,a1).
tparc(t5,p9,a1).
tparc(t6,p7,a1).
tparc(t7,p2,a0).
tparc(t8,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p7,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
