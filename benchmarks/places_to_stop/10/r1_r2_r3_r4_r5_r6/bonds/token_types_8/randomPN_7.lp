%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a6).
ptarc(p0,t8,a6).
ptarc(p3,t6,a1).
ptarc(p4,t0,a5).
ptarc(p4,t0,a6).
ptarcb(p4,t0,a1,a7).
ptarc(p4,t7,a4).
ptarc(p5,t4,a0).
ptarc(p7,t1,a6).
ptarc(p7,t1,a0).
ptarc(p7,t1,a5).
ptarc(p7,t1,a4).
ptarc(p7,t1,a1).
ptarc(p8,t2,a0).
ptarc(p9,t3,a4).
tparc(t0,p1,a5).
tparc(t0,p1,a6).
tparcb(t0,p3,a1,a7).
tparcb(t1,p1,a1,a6).
tparc(t1,p3,a0).
tparc(t1,p6,a4).
tparc(t1,p6,a5).
tparc(t2,p5,a0).
tparc(t3,p4,a4).
tparc(t4,p2,a0).
tparc(t5,p7,a6).
tparc(t6,p8,a1).
tparc(t7,p4,a4).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p4,a4,0).
holds(p4,a5,0).
holds(p5,a0,0).
holdsbonds(p4,a1,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
