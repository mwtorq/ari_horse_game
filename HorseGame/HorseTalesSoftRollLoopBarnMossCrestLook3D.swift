import SceneKit
import UIKit

/// Soft HT SoftRollLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTLBlooms(on: root)
        addJTLStems(on: root)
        addJTLLeaves(on: root)
        addJTLBees(on: root)
        addJTLDew(on: root)
        addJTLGrass(on: root)
        addJTLButterfly(on: root)
        addJTLStone(on: root)
        addJTLSoil(on: root)
        addJTLCloth(on: root)
        addJTLBase(on: root)
        addJTLShadow(on: root)
        polishSoftRollLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJTLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTLStems(on root: SCNNode) {
        if root.childNode(withName: "htJTLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTLBees(on root: SCNNode) {
        if root.childNode(withName: "htJTLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTLDew(on root: SCNNode) {
        if root.childNode(withName: "htJTLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTLStone(on root: SCNNode) {
        if root.childNode(withName: "htJTLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTLBase(on root: SCNNode) {
        if root.childNode(withName: "htJTLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRollLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
