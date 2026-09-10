%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a6).
ptarc(p0,t3,a1).
ptarc(p0,t3,a2).
ptarc(p0,t4,a8).
ptarc(p2,t7,a7).
ptarc(p3,t5,a7).
ptarc(p4,t0,a7).
ptarc(p4,t0,a6).
ptarc(p4,t0,a2).
ptarc(p6,t2,a9).
ptarc(p7,t6,a5).
ptarc(p8,t7,a1).
ptarc(p9,t1,a8).
ptarc(p9,t1,a7).
ptarcb(p9,t1,a3,a5).
tparc(t0,p1,a6).
tparcb(t0,p2,a2,a7).
tparcb(t1,p9,a7,a8).
tparcb(t1,p7,a3,a5).
tparc(t2,p2,a9).
tparcb(t3,p4,a2,a6).
tparc(t3,p8,a1).
tparc(t4,p5,a8).
tparc(t5,p6,a7).
tparc(t6,p3,a5).
tparc(t7,p2,a1).
tparc(t7,p2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a7,0).
holds(p6,a9,0).
holdsbonds(p9,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
