%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a1,a5).
ptarc(p0,t5,a3).
ptarc(p2,t5,a6).
ptarc(p3,t1,a2).
ptarc(p3,t1,a6).
ptarc(p5,t3,a0).
ptarc(p6,t2,a5).
ptarc(p7,t4,a1).
ptarc(p8,t0,a3).
ptarc(p8,t0,a1).
ptarc(p8,t0,a0).
ptarc(p8,t0,a7).
ptarc(p8,t0,a4).
ptarc(p9,t6,a0).
tparc(t0,p1,a3).
tparcb(t0,p5,a0,a7).
tparc(t0,p7,a4).
tparc(t0,p7,a1).
tparc(t1,p1,a6).
tparc(t1,p3,a2).
tparcb(t1,p3,a1,a5).
tparc(t2,p4,a5).
tparc(t3,p9,a0).
tparc(t4,p2,a1).
tparc(t5,p8,a3).
tparc(t5,p8,a6).
tparc(t6,p6,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a3,0).
holds(p2,a6,0).
holds(p3,a2,0).
holds(p5,a0,0).
holds(p8,a4,0).
holds(p8,a7,0).
holdsbonds(p0,a1,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
