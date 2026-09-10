%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t4,a6).
ptarc(p3,t3,a2).
ptarc(p4,t1,a7).
ptarc(p5,t2,a2).
ptarc(p6,t0,a6).
ptarc(p6,t0,a4).
ptarc(p6,t0,a2).
ptarc(p6,t5,a4).
ptarc(p6,t5,a3).
ptarcb(p6,t5,a0,a7).
ptarc(p7,t6,a6).
ptarc(p8,t7,a6).
ptarc(p9,t8,a7).
tparc(t0,p1,a2).
tparc(t0,p7,a4).
tparc(t0,p7,a6).
tparc(t1,p9,a7).
tparc(t2,p5,a2).
tparc(t2,p4,a0).
tparc(t3,p6,a2).
tparc(t4,p7,a6).
tparc(t5,p1,a3).
tparcb(t5,p1,a0,a7).
tparcb(t5,p1,a0,a4).
tparc(t6,p2,a6).
tparc(t7,p3,a6).
tparc(t8,p8,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a5,0).
holds(p2,a6,0).
holds(p3,a2,0).
holds(p6,a3,0).
holds(p6,a4,0).
holdsbonds(p6,a0,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
