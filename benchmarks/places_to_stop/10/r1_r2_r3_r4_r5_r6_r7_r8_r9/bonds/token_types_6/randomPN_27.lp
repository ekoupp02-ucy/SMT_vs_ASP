%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a1).
ptarc(p3,t6,a2).
ptarc(p4,t2,a4).
ptarc(p4,t3,a1).
ptarc(p5,t4,a4).
ptarc(p5,t4,a0).
ptarc(p5,t4,a1).
ptarc(p5,t4,a3).
ptarc(p6,t2,a3).
ptarc(p6,t3,a3).
ptarc(p7,t0,a4).
ptarc(p7,t0,a5).
ptarc(p7,t0,a4).
ptarcb(p7,t0,a1,a2).
ptarc(p9,t1,a0).
ptarc(p9,t1,a4).
tparc(t0,p5,a4).
tparc(t0,p5,a5).
tparc(t0,p5,a4).
tparcb(t0,p3,a1,a2).
tparcb(t0,p3,a1,a2).
tparc(t1,p8,a0).
tparc(t1,p2,a4).
tparcb(t2,p1,a3,a4).
tparcb(t3,p1,a1,a3).
tparcb(t4,p4,a1,a4).
tparc(t4,p6,a3).
tparc(t4,p6,a0).
tparc(t5,p7,a1).
tparc(t6,p9,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p4,a4,0).
holds(p5,a0,0).
holds(p5,a3,0).
holds(p7,a5,0).
holdsbonds(p7,a1,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
