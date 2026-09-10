%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p0,t2,a5).
ptarcb(p0,t2,a1,a7).
ptarc(p2,t6,a0).
ptarc(p3,t5,a3).
ptarc(p4,t4,a3).
ptarc(p5,t5,a7).
ptarc(p6,t3,a1).
ptarc(p7,t0,a3).
ptarc(p8,t1,a7).
ptarc(p8,t1,a6).
ptarc(p8,t1,a0).
ptarc(p8,t1,a3).
ptarc(p9,t7,a3).
tparc(t0,p9,a3).
tparcb(t1,p4,a3,a6).
tparc(t1,p1,a0).
tparc(t1,p1,a7).
tparc(t2,p3,a3).
tparcb(t2,p3,a1,a7).
tparc(t2,p6,a5).
tparc(t3,p5,a1).
tparc(t4,p4,a3).
tparc(t5,p7,a7).
tparc(t5,p7,a3).
tparc(t6,p8,a0).
tparc(t7,p2,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p2,a0,0).
holds(p8,a6,0).
holdsbonds(p0,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
