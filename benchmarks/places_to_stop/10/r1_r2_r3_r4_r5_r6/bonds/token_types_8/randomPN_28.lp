%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarcb(p0,t1,a3,a6).
ptarc(p0,t2,a2).
ptarc(p2,t4,a3).
ptarc(p3,t3,a1).
ptarc(p5,t5,a3).
ptarc(p7,t0,a0).
ptarc(p7,t0,a5).
ptarc(p7,t0,a4).
ptarc(p7,t0,a1).
ptarc(p7,t0,a6).
ptarc(p7,t0,a3).
ptarc(p7,t0,a7).
ptarc(p9,t6,a2).
tparc(t0,p1,a3).
tparc(t0,p3,a1).
tparc(t0,p4,a5).
tparc(t0,p4,a4).
tparc(t0,p6,a7).
tparc(t0,p6,a6).
tparc(t0,p8,a0).
tparc(t1,p9,a1).
tparcb(t1,p9,a3,a6).
tparc(t2,p9,a2).
tparc(t3,p3,a1).
tparc(t4,p5,a3).
tparc(t5,p7,a3).
tparc(t6,p2,a2).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p7,a0,0).
holds(p7,a4,0).
holds(p7,a5,0).
holds(p7,a7,0).
holdsbonds(p0,a3,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
