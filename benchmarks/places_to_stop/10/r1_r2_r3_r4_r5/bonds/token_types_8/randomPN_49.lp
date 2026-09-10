%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a3).
ptarc(p2,t4,a2).
ptarc(p3,t1,a6).
ptarcb(p3,t1,a2,a4).
ptarc(p4,t3,a2).
ptarc(p5,t0,a3).
ptarc(p5,t0,a5).
ptarc(p5,t0,a2).
ptarc(p5,t0,a4).
ptarc(p5,t0,a1).
ptarc(p8,t5,a4).
ptarc(p9,t6,a1).
tparcb(t0,p8,a2,a4).
tparc(t0,p1,a3).
tparc(t0,p9,a1).
tparc(t0,p9,a5).
tparc(t1,p4,a6).
tparcb(t1,p4,a2,a4).
tparc(t2,p3,a3).
tparc(t3,p2,a2).
tparc(t4,p5,a2).
tparc(t5,p7,a4).
tparc(t6,p6,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a3,0).
holds(p0,a7,0).
holds(p2,a2,0).
holds(p3,a4,0).
holds(p3,a6,0).
holds(p5,a1,0).
holds(p5,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
