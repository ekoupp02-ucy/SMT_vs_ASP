%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a7).
ptarcb(p2,t0,a1,a3).
ptarc(p2,t3,a4).
ptarc(p3,t6,a7).
ptarc(p4,t3,a6).
ptarc(p5,t4,a7).
ptarc(p5,t4,a4).
ptarc(p5,t4,a2).
ptarc(p6,t7,a3).
ptarc(p7,t2,a4).
ptarc(p7,t2,a6).
ptarcb(p7,t2,a1,a3).
ptarc(p9,t5,a2).
tparcb(t0,p6,a1,a3).
tparc(t1,p3,a7).
tparc(t2,p2,a4).
tparcb(t2,p2,a1,a3).
tparc(t2,p4,a6).
tparc(t3,p1,a6).
tparc(t3,p8,a4).
tparc(t4,p1,a2).
tparcb(t4,p8,a4,a7).
tparc(t5,p5,a2).
tparc(t6,p7,a7).
tparc(t7,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p2,a4,0).
holds(p4,a6,0).
holds(p5,a2,0).
holdsbonds(p2,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
