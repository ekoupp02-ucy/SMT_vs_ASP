%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarcb(p0,t4,a0,a3).
ptarc(p2,t7,a5).
ptarc(p3,t3,a3).
ptarc(p4,t1,a2).
ptarc(p4,t1,a5).
ptarc(p6,t0,a5).
ptarc(p7,t5,a0).
ptarc(p8,t6,a5).
ptarc(p9,t2,a0).
tparc(t0,p2,a5).
tparc(t1,p1,a2).
tparc(t1,p8,a5).
tparc(t2,p7,a0).
tparc(t3,p4,a3).
tparc(t4,p6,a3).
tparcb(t4,p6,a0,a3).
tparc(t5,p3,a0).
tparc(t6,p5,a5).
tparc(t7,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a5,0).
holds(p4,a2,0).
holdsbonds(p0,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
