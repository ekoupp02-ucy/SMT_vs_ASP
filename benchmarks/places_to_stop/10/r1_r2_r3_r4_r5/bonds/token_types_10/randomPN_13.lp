%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p2,t4,a6).
ptarc(p3,t2,a6).
ptarc(p4,t3,a6).
ptarc(p6,t5,a8).
ptarc(p7,t0,a8).
ptarc(p8,t7,a8).
ptarc(p8,t7,a2).
ptarc(p8,t7,a3).
ptarcb(p9,t6,a2,a8).
tparc(t0,p6,a8).
tparc(t1,p3,a6).
tparc(t2,p2,a6).
tparc(t3,p1,a6).
tparc(t4,p8,a6).
tparc(t5,p4,a8).
tparcb(t6,p7,a2,a8).
tparc(t7,p5,a8).
tparcb(t7,p9,a2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p8,a3,0).
holdsbonds(p9,a2,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
