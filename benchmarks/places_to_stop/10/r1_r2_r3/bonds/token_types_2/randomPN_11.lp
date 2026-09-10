%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a0).
ptarc(p2,t2,a1).
ptarc(p3,t0,a0).
ptarc(p4,t1,a1).
ptarcb(p4,t1,a0,a1).
ptarc(p5,t5,a1).
ptarc(p6,t8,a1).
ptarc(p7,t7,a0).
ptarc(p8,t6,a1).
ptarc(p9,t4,a1).
tparc(t0,p7,a0).
tparc(t1,p2,a1).
tparcb(t1,p2,a0,a1).
tparc(t2,p3,a1).
tparc(t3,p4,a0).
tparc(t4,p1,a1).
tparc(t5,p6,a1).
tparc(t6,p5,a1).
tparc(t7,p8,a0).
tparc(t8,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p4,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
