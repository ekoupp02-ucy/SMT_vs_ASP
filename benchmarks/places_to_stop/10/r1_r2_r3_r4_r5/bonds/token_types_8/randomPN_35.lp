%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a4).
ptarc(p0,t7,a3).
ptarc(p2,t1,a6).
ptarc(p2,t1,a4).
ptarc(p2,t1,a5).
ptarc(p3,t2,a5).
ptarc(p4,t3,a3).
ptarc(p6,t5,a4).
ptarc(p6,t5,a2).
ptarc(p6,t5,a7).
ptarc(p8,t0,a5).
ptarc(p9,t6,a4).
ptarcb(p9,t6,a3,a6).
tparc(t0,p3,a5).
tparc(t1,p1,a6).
tparc(t1,p6,a4).
tparc(t1,p6,a5).
tparc(t2,p2,a5).
tparc(t3,p3,a3).
tparc(t4,p4,a4).
tparc(t5,p5,a2).
tparc(t5,p5,a7).
tparc(t5,p7,a4).
tparc(t6,p8,a4).
tparcb(t6,p8,a3,a6).
tparc(t7,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p6,a2,0).
holds(p6,a7,0).
holdsbonds(p9,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
