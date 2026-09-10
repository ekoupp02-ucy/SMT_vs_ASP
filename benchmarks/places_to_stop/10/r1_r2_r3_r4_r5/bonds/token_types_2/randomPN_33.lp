%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a0).
ptarc(p2,t4,a1).
ptarc(p2,t4,a0).
ptarc(p3,t1,a0).
ptarc(p4,t3,a0).
ptarc(p4,t5,a0).
ptarcb(p5,t7,a0,a1).
ptarc(p7,t6,a0).
ptarcb(p8,t0,a0,a1).
tparcb(t0,p6,a0,a1).
tparc(t1,p7,a0).
tparc(t2,p3,a0).
tparc(t3,p2,a0).
tparc(t4,p5,a0).
tparc(t4,p9,a1).
tparc(t5,p2,a0).
tparc(t6,p4,a0).
tparcb(t7,p8,a0,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p5,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
