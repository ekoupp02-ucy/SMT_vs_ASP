%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t7,a0).
ptarc(p2,t1,a0).
ptarc(p3,t2,a1).
ptarc(p4,t3,a1).
ptarc(p5,t0,a0).
ptarc(p6,t5,a0).
ptarc(p7,t6,a1).
ptarcb(p7,t6,a0,a1).
ptarc(p8,t4,a1).
ptarc(p9,t8,a0).
tparc(t0,p9,a0).
tparc(t1,p1,a0).
tparc(t2,p4,a1).
tparc(t3,p2,a1).
tparc(t4,p7,a1).
tparc(t5,p5,a0).
tparc(t6,p6,a1).
tparcb(t6,p6,a0,a1).
tparc(t7,p8,a0).
tparc(t8,p3,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p7,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
