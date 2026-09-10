%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a6).
ptarc(p2,t0,a0).
ptarc(p3,t7,a0).
ptarcb(p3,t7,a3,a5).
ptarc(p4,t5,a2).
ptarc(p5,t4,a5).
ptarc(p6,t3,a2).
ptarc(p7,t1,a3).
ptarc(p8,t2,a2).
ptarc(p9,t8,a0).
tparc(t0,p9,a0).
tparc(t1,p3,a3).
tparc(t2,p4,a2).
tparc(t3,p2,a2).
tparc(t4,p1,a5).
tparc(t5,p6,a2).
tparc(t6,p7,a6).
tparc(t7,p8,a0).
tparcb(t7,p8,a3,a5).
tparc(t8,p5,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p2,a0,0).
holds(p4,a2,0).
holdsbonds(p3,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
