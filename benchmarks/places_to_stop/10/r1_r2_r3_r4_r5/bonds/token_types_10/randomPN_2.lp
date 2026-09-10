%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a4).
ptarc(p3,t1,a2).
ptarc(p4,t3,a4).
ptarc(p5,t0,a0).
ptarc(p5,t0,a2).
ptarcb(p5,t0,a5,a7).
ptarc(p7,t5,a2).
ptarc(p8,t4,a6).
ptarc(p9,t6,a4).
tparc(t0,p3,a2).
tparcb(t0,p3,a5,a7).
tparc(t0,p6,a0).
tparc(t1,p7,a2).
tparc(t2,p4,a4).
tparc(t3,p9,a4).
tparc(t4,p2,a6).
tparc(t5,p8,a2).
tparc(t6,p5,a4).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a2,0).
holds(p5,a0,0).
holds(p8,a6,0).
holdsbonds(p5,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
