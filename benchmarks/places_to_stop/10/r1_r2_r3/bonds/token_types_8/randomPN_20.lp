%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a1).
ptarcb(p0,t1,a6,a7).
ptarc(p2,t4,a6).
ptarc(p3,t2,a6).
ptarc(p4,t3,a1).
ptarc(p5,t0,a0).
ptarc(p6,t6,a6).
ptarc(p7,t5,a6).
ptarc(p8,t7,a5).
ptarc(p9,t8,a6).
tparc(t0,p1,a0).
tparc(t1,p4,a1).
tparcb(t1,p4,a6,a7).
tparc(t2,p2,a6).
tparc(t3,p3,a1).
tparc(t4,p6,a6).
tparc(t5,p9,a6).
tparc(t6,p7,a6).
tparc(t7,p5,a5).
tparc(t8,p8,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p5,a0,0).
holds(p8,a5,0).
holdsbonds(p0,a6,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
