%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t8,a6).
ptarc(p2,t2,a5).
ptarc(p3,t1,a7).
ptarc(p4,t3,a6).
ptarc(p5,t6,a1).
ptarc(p6,t5,a7).
ptarc(p7,t0,a6).
ptarc(p8,t7,a5).
ptarc(p9,t4,a1).
ptarcb(p9,t4,a0,a6).
tparc(t0,p4,a6).
tparc(t1,p6,a7).
tparc(t2,p8,a5).
tparc(t3,p2,a6).
tparc(t4,p5,a1).
tparcb(t4,p5,a0,a6).
tparc(t5,p1,a7).
tparc(t6,p7,a1).
tparc(t7,p3,a5).
tparc(t8,p9,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p2,a5,0).
holds(p3,a7,0).
holds(p5,a1,0).
holdsbonds(p9,a0,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
