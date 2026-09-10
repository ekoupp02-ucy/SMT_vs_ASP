%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p2,t3,a0).
ptarc(p3,t1,a2).
ptarc(p4,t2,a5).
ptarc(p5,t4,a2).
ptarc(p6,t8,a4).
ptarc(p7,t6,a4).
ptarc(p8,t7,a6).
ptarc(p9,t0,a1).
ptarcb(p9,t0,a2,a6).
tparc(t0,p8,a1).
tparcb(t0,p8,a2,a6).
tparc(t1,p5,a2).
tparc(t2,p3,a5).
tparc(t3,p4,a0).
tparc(t4,p1,a2).
tparc(t5,p7,a4).
tparc(t6,p6,a4).
tparc(t7,p2,a6).
tparc(t8,p9,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a7,0).
holds(p2,a0,0).
holds(p4,a5,0).
holds(p9,a1,0).
holdsbonds(p9,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
