%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a4).
ptarc(p3,t4,a6).
ptarcb(p3,t4,a0,a2).
ptarc(p4,t2,a6).
ptarc(p5,t3,a6).
ptarc(p6,t0,a1).
ptarc(p6,t0,a7).
ptarc(p6,t0,a0).
ptarc(p6,t0,a5).
ptarc(p6,t0,a3).
ptarc(p8,t1,a6).
ptarc(p9,t6,a5).
tparcb(t0,p9,a3,a5).
tparc(t0,p7,a7).
tparc(t0,p7,a0).
tparc(t0,p1,a1).
tparc(t1,p4,a6).
tparc(t2,p5,a6).
tparc(t3,p3,a6).
tparc(t4,p6,a6).
tparcb(t4,p6,a0,a2).
tparc(t5,p8,a4).
tparc(t6,p2,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p3,a6,0).
holds(p6,a1,0).
holds(p6,a3,0).
holds(p6,a5,0).
holds(p6,a7,0).
holdsbonds(p3,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
