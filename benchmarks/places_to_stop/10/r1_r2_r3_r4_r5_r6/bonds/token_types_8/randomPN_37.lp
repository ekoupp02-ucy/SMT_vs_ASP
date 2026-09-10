%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a3).
ptarc(p0,t2,a1).
ptarc(p2,t7,a3).
ptarc(p3,t3,a3).
ptarcb(p3,t3,a1,a6).
ptarc(p4,t6,a1).
ptarc(p5,t0,a6).
ptarc(p6,t5,a6).
ptarc(p7,t4,a5).
ptarc(p8,t0,a5).
ptarc(p9,t8,a5).
tparc(t0,p6,a6).
tparc(t0,p6,a5).
tparc(t1,p1,a3).
tparc(t2,p4,a1).
tparc(t3,p2,a3).
tparcb(t3,p2,a1,a6).
tparc(t4,p9,a5).
tparc(t5,p1,a6).
tparc(t6,p7,a1).
tparc(t7,p8,a3).
tparc(t8,p3,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p7,a5,0).
holdsbonds(p3,a1,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
