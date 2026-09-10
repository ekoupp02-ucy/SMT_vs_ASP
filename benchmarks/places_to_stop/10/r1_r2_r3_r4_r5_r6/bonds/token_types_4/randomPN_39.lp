%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a2).
ptarc(p2,t0,a3).
ptarcb(p3,t2,a0,a2).
ptarc(p4,t5,a3).
ptarc(p7,t4,a3).
ptarc(p8,t2,a3).
ptarc(p9,t3,a3).
ptarc(p9,t3,a1).
ptarc(p9,t3,a0).
ptarc(p9,t3,a2).
tparc(t0,p7,a3).
tparc(t1,p2,a2).
tparc(t2,p5,a3).
tparcb(t2,p5,a0,a2).
tparcb(t3,p6,a1,a2).
tparc(t3,p3,a3).
tparc(t3,p3,a0).
tparc(t4,p4,a3).
tparc(t5,p9,a3).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p2,a3,0).
holds(p9,a1,0).
holdsbonds(p3,a0,a2,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
