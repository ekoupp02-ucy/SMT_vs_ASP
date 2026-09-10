%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a0).
ptarc(p2,t4,a5).
ptarc(p3,t2,a5).
ptarc(p4,t7,a0).
ptarc(p5,t8,a5).
ptarc(p6,t5,a2).
ptarc(p7,t6,a0).
ptarc(p8,t3,a5).
ptarc(p9,t0,a3).
ptarcb(p9,t0,a1,a2).
tparc(t0,p6,a3).
tparcb(t0,p6,a1,a2).
tparc(t1,p7,a0).
tparc(t2,p2,a5).
tparc(t3,p3,a5).
tparc(t4,p5,a5).
tparc(t5,p1,a2).
tparc(t6,p4,a0).
tparc(t7,p8,a0).
tparc(t8,p9,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a5,0).
holds(p9,a3,0).
holdsbonds(p9,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
