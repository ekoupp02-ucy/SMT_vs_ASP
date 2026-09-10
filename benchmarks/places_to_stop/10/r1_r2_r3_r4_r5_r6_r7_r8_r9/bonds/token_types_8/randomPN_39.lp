%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a5).
ptarc(p0,t3,a0).
ptarc(p0,t4,a4).
ptarc(p2,t5,a5).
ptarc(p4,t0,a2).
ptarc(p4,t0,a7).
ptarc(p5,t1,a5).
ptarc(p6,t0,a0).
ptarc(p6,t0,a1).
ptarcb(p6,t0,a4,a6).
ptarc(p8,t6,a4).
ptarc(p9,t7,a5).
tparcb(t0,p7,a0,a7).
tparc(t0,p8,a2).
tparc(t0,p3,a1).
tparcb(t0,p1,a4,a6).
tparc(t1,p2,a5).
tparc(t2,p9,a5).
tparc(t3,p2,a0).
tparc(t4,p5,a4).
tparc(t5,p6,a5).
tparc(t6,p4,a4).
tparc(t7,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p4,a2,0).
holds(p4,a7,0).
holds(p6,a1,0).
holdsbonds(p6,a4,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
