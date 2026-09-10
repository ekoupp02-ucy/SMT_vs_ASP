%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a3).
ptarc(p3,t0,a3).
ptarc(p3,t0,a4).
ptarc(p3,t0,a2).
ptarc(p3,t2,a2).
ptarcb(p3,t2,a0,a3).
ptarc(p4,t3,a3).
ptarc(p5,t5,a3).
ptarc(p6,t8,a3).
ptarc(p7,t1,a3).
ptarc(p8,t7,a3).
ptarc(p9,t4,a0).
tparc(t0,p1,a2).
tparcb(t0,p4,a3,a4).
tparc(t1,p8,a3).
tparcb(t2,p1,a0,a3).
tparc(t2,p4,a2).
tparc(t3,p5,a3).
tparc(t4,p2,a0).
tparc(t5,p6,a3).
tparc(t6,p7,a3).
tparc(t7,p3,a3).
tparc(t8,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p3,a2,0).
holds(p3,a4,0).
holdsbonds(p3,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
