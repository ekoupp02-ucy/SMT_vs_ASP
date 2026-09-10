%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t3,a3).
ptarc(p0,t6,a3).
ptarc(p5,t2,a4).
ptarc(p6,t4,a3).
ptarc(p7,t0,a3).
ptarc(p7,t0,a2).
ptarc(p7,t0,a1).
ptarcb(p7,t0,a4,a6).
ptarc(p8,t5,a3).
ptarcb(p9,t1,a4,a6).
tparc(t0,p1,a1).
tparc(t0,p1,a2).
tparcb(t0,p3,a4,a6).
tparc(t0,p9,a3).
tparcb(t1,p4,a4,a6).
tparc(t2,p2,a4).
tparc(t3,p6,a3).
tparc(t4,p8,a3).
tparc(t5,p7,a3).
tparc(t6,p6,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p7,a1,0).
holds(p7,a2,0).
holdsbonds(p7,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
