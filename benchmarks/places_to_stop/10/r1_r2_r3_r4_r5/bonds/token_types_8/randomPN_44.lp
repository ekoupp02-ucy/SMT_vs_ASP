%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarc(p0,t1,a2).
ptarc(p0,t1,a0).
ptarc(p0,t1,a3).
ptarc(p2,t3,a4).
ptarcb(p3,t5,a2,a7).
ptarc(p3,t6,a0).
ptarc(p4,t2,a3).
ptarcb(p5,t0,a2,a3).
ptarc(p6,t4,a3).
ptarc(p6,t4,a4).
ptarc(p6,t4,a2).
ptarc(p7,t3,a3).
ptarc(p9,t2,a1).
tparcb(t0,p8,a2,a3).
tparcb(t1,p4,a2,a3).
tparc(t1,p3,a7).
tparc(t1,p3,a0).
tparc(t2,p2,a3).
tparc(t2,p7,a1).
tparc(t3,p5,a3).
tparc(t3,p5,a4).
tparc(t4,p2,a4).
tparcb(t4,p7,a2,a3).
tparcb(t5,p6,a2,a7).
tparc(t6,p9,a0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p2,a4,0).
holds(p9,a1,0).
holdsbonds(p3,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
