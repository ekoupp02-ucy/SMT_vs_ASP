%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a3).
ptarc(p0,t5,a3).
ptarc(p3,t1,a0).
ptarc(p4,t3,a2).
ptarc(p6,t6,a3).
ptarc(p8,t0,a4).
ptarc(p8,t0,a5).
ptarcb(p8,t0,a8,a9).
ptarc(p9,t2,a7).
ptarc(p9,t2,a5).
ptarc(p9,t2,a6).
ptarc(p9,t2,a9).
ptarc(p9,t2,a2).
ptarc(p9,t2,a1).
tparc(t0,p2,a5).
tparcb(t0,p5,a8,a9).
tparc(t0,p7,a4).
tparc(t1,p1,a0).
tparcb(t2,p7,a6,a7).
tparc(t2,p2,a9).
tparc(t2,p4,a2).
tparc(t2,p5,a5).
tparc(t2,p5,a1).
tparc(t3,p3,a2).
tparc(t4,p6,a3).
tparc(t5,p8,a3).
tparc(t6,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p3,a0,0).
holds(p4,a2,0).
holds(p8,a4,0).
holds(p8,a5,0).
holds(p9,a1,0).
holds(p9,a6,0).
holds(p9,a7,0).
holdsbonds(p8,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
