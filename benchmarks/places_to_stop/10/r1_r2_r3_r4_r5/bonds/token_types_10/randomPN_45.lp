%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a7).
ptarc(p2,t6,a6).
ptarc(p2,t7,a1).
ptarc(p3,t2,a6).
ptarc(p4,t4,a1).
ptarcb(p4,t4,a5,a7).
ptarc(p6,t8,a7).
ptarc(p7,t5,a6).
ptarc(p8,t0,a6).
ptarc(p8,t0,a5).
ptarc(p8,t0,a2).
ptarc(p9,t1,a6).
tparcb(t0,p5,a2,a6).
tparc(t0,p1,a5).
tparc(t1,p3,a6).
tparc(t2,p7,a6).
tparc(t3,p4,a7).
tparc(t4,p6,a1).
tparcb(t4,p6,a5,a7).
tparc(t5,p2,a6).
tparc(t6,p8,a6).
tparc(t7,p8,a1).
tparc(t8,p9,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a1,0).
holds(p2,a6,0).
holds(p8,a2,0).
holdsbonds(p4,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
