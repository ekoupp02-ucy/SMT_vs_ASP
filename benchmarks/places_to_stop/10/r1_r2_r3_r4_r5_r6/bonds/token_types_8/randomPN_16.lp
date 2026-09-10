%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a6).
ptarc(p0,t4,a6).
ptarc(p2,t0,a0).
ptarc(p2,t0,a7).
ptarc(p2,t0,a2).
ptarc(p2,t0,a1).
ptarc(p2,t0,a3).
ptarc(p2,t0,a5).
ptarc(p3,t2,a5).
ptarc(p5,t3,a2).
ptarcb(p5,t3,a0,a6).
ptarc(p6,t5,a7).
ptarc(p8,t6,a6).
ptarc(p9,t5,a5).
tparc(t0,p1,a1).
tparc(t0,p6,a0).
tparc(t0,p6,a7).
tparc(t0,p7,a2).
tparc(t0,p7,a3).
tparc(t0,p9,a5).
tparc(t1,p5,a6).
tparc(t2,p2,a5).
tparc(t3,p8,a2).
tparcb(t3,p8,a0,a6).
tparc(t4,p5,a6).
tparcb(t5,p4,a5,a7).
tparc(t6,p3,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a4,0).
holds(p2,a1,0).
holds(p2,a2,0).
holds(p2,a3,0).
holds(p2,a5,0).
holds(p2,a7,0).
holdsbonds(p5,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
