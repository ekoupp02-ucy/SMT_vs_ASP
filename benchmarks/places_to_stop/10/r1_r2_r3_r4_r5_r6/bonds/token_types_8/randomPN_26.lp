%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t6,a4).
ptarc(p0,t7,a1).
ptarc(p0,t7,a4).
ptarcb(p0,t7,a2,a7).
ptarc(p3,t0,a2).
ptarc(p3,t0,a6).
ptarc(p4,t2,a2).
ptarc(p5,t3,a4).
ptarc(p6,t4,a6).
ptarc(p7,t5,a6).
ptarc(p8,t1,a1).
ptarc(p9,t1,a2).
tparc(t0,p4,a2).
tparc(t0,p6,a6).
tparcb(t1,p3,a1,a2).
tparc(t2,p2,a2).
tparc(t3,p1,a4).
tparc(t4,p7,a6).
tparc(t5,p5,a6).
tparc(t6,p3,a4).
tparc(t7,p8,a1).
tparc(t7,p8,a4).
tparcb(t7,p9,a2,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p3,a6,0).
holdsbonds(p0,a2,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
