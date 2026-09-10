%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a4).
ptarc(p0,t3,a1).
ptarc(p0,t6,a8).
ptarc(p2,t7,a1).
ptarc(p3,t2,a5).
ptarcb(p4,t1,a1,a6).
ptarc(p6,t4,a1).
ptarc(p7,t5,a4).
ptarc(p8,t0,a4).
ptarc(p8,t0,a2).
tparc(t0,p2,a4).
tparc(t0,p7,a2).
tparcb(t1,p5,a1,a6).
tparc(t2,p4,a5).
tparc(t3,p7,a4).
tparc(t3,p2,a1).
tparc(t4,p1,a1).
tparc(t5,p3,a4).
tparc(t6,p8,a8).
tparc(t7,p9,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a5,0).
holds(p8,a2,0).
holdsbonds(p4,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
