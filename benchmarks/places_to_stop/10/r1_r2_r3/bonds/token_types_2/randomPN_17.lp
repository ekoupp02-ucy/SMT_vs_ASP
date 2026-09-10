%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a1).
ptarc(p2,t0,a0).
ptarc(p3,t2,a0).
ptarc(p4,t3,a1).
ptarc(p5,t7,a1).
ptarc(p6,t5,a1).
ptarc(p7,t6,a0).
ptarc(p8,t1,a0).
ptarc(p9,t8,a0).
ptarcb(p9,t8,a0,a1).
tparc(t0,p9,a0).
tparc(t1,p3,a0).
tparc(t2,p7,a0).
tparc(t3,p6,a1).
tparc(t4,p5,a1).
tparc(t5,p2,a1).
tparc(t6,p4,a0).
tparc(t7,p8,a1).
tparc(t8,p1,a0).
tparcb(t8,p1,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p9,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
