%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t0,a1).
ptarc(p0,t0,a2).
ptarc(p0,t0,a3).
ptarc(p0,t3,a3).
ptarc(p0,t4,a3).
ptarc(p3,t7,a5).
ptarc(p4,t1,a5).
ptarc(p4,t1,a1).
ptarc(p4,t1,a2).
ptarcb(p4,t1,a3,a4).
ptarc(p5,t5,a3).
ptarc(p6,t6,a5).
ptarc(p7,t2,a5).
ptarc(p8,t8,a5).
ptarc(p9,t7,a1).
tparc(t0,p9,a3).
tparc(t0,p3,a1).
tparc(t0,p1,a2).
tparc(t1,p9,a1).
tparcb(t1,p1,a3,a4).
tparcb(t1,p1,a2,a3).
tparc(t1,p3,a5).
tparc(t2,p8,a5).
tparc(t3,p5,a3).
tparc(t4,p5,a3).
tparc(t5,p4,a3).
tparc(t6,p2,a5).
tparcb(t7,p7,a1,a5).
tparc(t8,p6,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p3,a5,0).
holdsbonds(p4,a3,a4,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
