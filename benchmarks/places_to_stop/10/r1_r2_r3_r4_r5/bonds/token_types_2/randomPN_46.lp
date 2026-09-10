%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a0,a1).
ptarc(p0,t2,a1).
ptarc(p3,t6,a1).
ptarc(p4,t7,a0).
ptarc(p4,t7,a1).
ptarc(p4,t8,a0).
ptarc(p5,t4,a1).
ptarc(p6,t5,a1).
ptarc(p6,t5,a0).
ptarc(p7,t0,a1).
ptarc(p7,t0,a0).
ptarc(p8,t3,a0).
ptarc(p8,t3,a1).
tparc(t0,p2,a1).
tparc(t0,p4,a0).
tparcb(t1,p2,a0,a1).
tparc(t2,p5,a1).
tparc(t3,p9,a1).
tparc(t3,p1,a0).
tparc(t4,p3,a1).
tparc(t5,p9,a1).
tparc(t5,p1,a0).
tparc(t6,p7,a1).
tparc(t7,p1,a0).
tparc(t7,p9,a1).
tparc(t8,p8,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
