%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p0,t6,a4).
ptarc(p0,t6,a5).
ptarc(p0,t6,a2).
ptarc(p3,t2,a2).
ptarc(p4,t4,a2).
ptarc(p5,t3,a3).
ptarc(p6,t1,a7).
ptarc(p6,t1,a4).
ptarcb(p6,t1,a2,a6).
ptarc(p7,t7,a5).
ptarc(p8,t7,a4).
ptarc(p9,t0,a7).
ptarc(p9,t0,a4).
tparc(t0,p1,a4).
tparc(t0,p3,a7).
tparc(t1,p1,a4).
tparcb(t1,p1,a2,a6).
tparc(t1,p3,a7).
tparc(t2,p4,a2).
tparc(t3,p2,a3).
tparc(t4,p5,a2).
tparc(t5,p6,a4).
tparc(t6,p7,a5).
tparc(t6,p8,a4).
tparc(t6,p8,a2).
tparcb(t7,p9,a4,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p5,a3,0).
holds(p6,a7,0).
holdsbonds(p6,a2,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
