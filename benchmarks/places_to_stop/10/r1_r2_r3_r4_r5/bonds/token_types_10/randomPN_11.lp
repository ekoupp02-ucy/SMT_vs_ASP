%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a9).
ptarc(p2,t2,a7).
ptarc(p3,t0,a6).
ptarc(p3,t0,a7).
ptarc(p3,t0,a5).
ptarc(p5,t4,a7).
ptarc(p6,t3,a4).
ptarc(p7,t6,a3).
ptarcb(p7,t6,a8,a9).
ptarc(p8,t1,a7).
ptarc(p9,t7,a7).
tparcb(t0,p1,a5,a6).
tparc(t0,p4,a7).
tparc(t1,p5,a7).
tparc(t2,p3,a7).
tparc(t3,p2,a4).
tparc(t4,p9,a7).
tparc(t5,p7,a9).
tparc(t6,p8,a3).
tparcb(t6,p8,a8,a9).
tparc(t7,p6,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a2,0).
holds(p2,a7,0).
holds(p3,a5,0).
holds(p3,a6,0).
holds(p6,a4,0).
holds(p7,a3,0).
holdsbonds(p7,a8,a9,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
