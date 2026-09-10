%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p0,t1,a5).
ptarc(p0,t1,a6).
ptarcb(p2,t0,a2,a5).
ptarc(p2,t6,a1).
ptarc(p3,t6,a7).
ptarc(p4,t3,a3).
ptarc(p5,t4,a5).
ptarc(p6,t5,a0).
ptarc(p6,t5,a4).
ptarcb(p6,t5,a3,a7).
ptarc(p8,t2,a5).
ptarc(p8,t2,a9).
ptarc(p8,t2,a4).
ptarc(p9,t3,a4).
tparcb(t0,p6,a2,a5).
tparc(t1,p3,a2).
tparc(t1,p5,a5).
tparc(t1,p5,a6).
tparc(t2,p7,a5).
tparcb(t2,p1,a4,a9).
tparc(t3,p1,a4).
tparc(t3,p7,a3).
tparc(t4,p2,a5).
tparc(t5,p9,a4).
tparcb(t5,p9,a3,a7).
tparc(t5,p4,a0).
tparcb(t6,p8,a1,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a6,0).
holds(p0,a8,0).
holds(p2,a1,0).
holds(p6,a0,0).
holds(p6,a4,0).
holds(p8,a9,0).
holdsbonds(p2,a2,a5,0).
holdsbonds(p6,a3,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
