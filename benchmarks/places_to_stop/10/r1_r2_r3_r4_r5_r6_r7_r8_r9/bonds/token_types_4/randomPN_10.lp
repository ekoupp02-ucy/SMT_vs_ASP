%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a1).
ptarc(p2,t2,a1).
ptarc(p2,t6,a0).
ptarc(p3,t0,a2).
ptarc(p3,t4,a0).
ptarc(p4,t5,a0).
ptarc(p5,t1,a1).
ptarc(p5,t1,a2).
ptarcb(p5,t1,a0,a3).
ptarc(p6,t7,a2).
ptarc(p7,t3,a0).
tparc(t0,p6,a2).
tparcb(t1,p1,a0,a3).
tparc(t1,p8,a2).
tparc(t1,p9,a1).
tparc(t2,p6,a1).
tparc(t3,p3,a0).
tparc(t4,p3,a0).
tparc(t5,p2,a0).
tparc(t6,p5,a0).
tparc(t7,p4,a2).
tparc(t8,p7,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p3,a2,0).
holdsbonds(p5,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
