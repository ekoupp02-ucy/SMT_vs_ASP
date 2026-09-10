%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t2,a2).
ptarc(p3,t0,a1).
ptarc(p3,t0,a2).
ptarc(p3,t0,a0).
ptarc(p3,t0,a3).
ptarc(p3,t6,a3).
ptarc(p3,t6,a2).
ptarc(p3,t6,a0).
ptarc(p5,t3,a0).
ptarc(p6,t4,a2).
ptarc(p7,t5,a0).
ptarc(p8,t7,a3).
ptarc(p9,t8,a0).
ptarcb(p9,t8,a2,a3).
tparc(t0,p7,a1).
tparc(t0,p7,a0).
tparc(t0,p8,a2).
tparc(t0,p8,a3).
tparc(t1,p6,a2).
tparc(t2,p9,a2).
tparc(t3,p4,a0).
tparc(t4,p2,a2).
tparc(t5,p1,a0).
tparcb(t6,p5,a0,a2).
tparc(t6,p7,a3).
tparc(t7,p5,a3).
tparc(t8,p3,a0).
tparcb(t8,p3,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p3,a0,0).
holds(p3,a1,0).
holdsbonds(p9,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
