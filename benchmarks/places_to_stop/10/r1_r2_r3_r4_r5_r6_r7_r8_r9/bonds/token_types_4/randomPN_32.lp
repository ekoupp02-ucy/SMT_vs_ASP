%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a3).
ptarc(p2,t7,a1).
ptarcb(p2,t7,a0,a1).
ptarc(p3,t2,a3).
ptarc(p3,t3,a3).
ptarc(p3,t6,a0).
ptarc(p4,t5,a0).
ptarc(p5,t0,a3).
ptarc(p5,t0,a1).
ptarc(p5,t0,a2).
ptarc(p5,t0,a0).
ptarc(p6,t4,a2).
ptarc(p7,t5,a2).
ptarc(p8,t1,a1).
ptarc(p9,t8,a1).
tparc(t0,p1,a2).
tparc(t0,p2,a1).
tparc(t0,p3,a3).
tparc(t0,p7,a0).
tparc(t1,p1,a1).
tparc(t2,p3,a3).
tparc(t3,p4,a3).
tparc(t4,p5,a2).
tparc(t5,p6,a0).
tparc(t5,p6,a2).
tparc(t5,p6,a3).
tparc(t6,p3,a0).
tparc(t7,p9,a1).
tparcb(t7,p9,a0,a1).
tparc(t8,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p5,a2,0).
holdsbonds(p2,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
