%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a1).
ptarc(p2,t1,a1).
ptarc(p3,t0,a1).
ptarc(p4,t2,a2).
ptarc(p5,t3,a4).
ptarc(p5,t3,a5).
ptarc(p5,t3,a6).
ptarcb(p6,t4,a1,a3).
ptarc(p7,t0,a3).
ptarc(p8,t2,a6).
ptarc(p9,t5,a5).
tparc(t0,p2,a1).
tparc(t0,p5,a3).
tparc(t1,p1,a1).
tparc(t2,p6,a2).
tparc(t2,p6,a6).
tparc(t2,p6,a1).
tparc(t3,p9,a5).
tparcb(t3,p8,a4,a6).
tparcb(t4,p3,a1,a3).
tparc(t5,p4,a5).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a7,0).
holds(p4,a2,0).
holds(p5,a4,0).
holds(p5,a5,0).
holds(p5,a6,0).
holdsbonds(p6,a1,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
