%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a4).
ptarc(p0,t0,a1).
ptarcb(p0,t0,a2,a3).
ptarc(p3,t1,a4).
ptarc(p4,t2,a5).
ptarc(p4,t2,a0).
ptarc(p4,t2,a3).
ptarc(p4,t3,a2).
ptarc(p4,t6,a5).
ptarc(p5,t4,a4).
ptarc(p6,t5,a2).
ptarc(p8,t7,a3).
ptarc(p9,t8,a2).
tparc(t0,p6,a1).
tparcb(t0,p3,a2,a3).
tparcb(t0,p3,a2,a4).
tparc(t1,p5,a4).
tparc(t2,p8,a3).
tparcb(t2,p1,a0,a5).
tparc(t3,p9,a2).
tparc(t4,p2,a4).
tparc(t5,p4,a2).
tparc(t6,p4,a5).
tparc(t7,p7,a3).
tparc(t8,p6,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p4,a0,0).
holds(p4,a5,0).
holdsbonds(p0,a2,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
