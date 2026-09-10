%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarcb(p0,t1,a0,a1).
ptarc(p2,t0,a0).
ptarc(p3,t2,a1).
ptarc(p4,t3,a0).
ptarc(p5,t6,a0).
ptarc(p6,t8,a0).
ptarc(p7,t4,a1).
ptarc(p7,t7,a0).
ptarc(p8,t5,a1).
ptarc(p8,t5,a0).
tparc(t0,p5,a0).
tparc(t1,p3,a1).
tparcb(t1,p3,a0,a1).
tparc(t2,p2,a1).
tparc(t3,p6,a0).
tparc(t4,p4,a1).
tparc(t5,p1,a1).
tparc(t5,p9,a0).
tparc(t6,p7,a0).
tparc(t7,p4,a0).
tparc(t8,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
