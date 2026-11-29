import SceneKit
import UIKit

/// Soft HT SoftInkLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMBBlooms(on: root)
        addJMBStems(on: root)
        addJMBLeaves(on: root)
        addJMBBees(on: root)
        addJMBDew(on: root)
        addJMBGrass(on: root)
        addJMBButterfly(on: root)
        addJMBStone(on: root)
        addJMBSoil(on: root)
        addJMBCloth(on: root)
        addJMBBase(on: root)
        addJMBShadow(on: root)
        polishSoftInkLoopBarnMossCrestMaterials(on: root)
    }

    private static func addJMBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMBStems(on root: SCNNode) {
        if root.childNode(withName: "htJMBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMBBees(on root: SCNNode) {
        if root.childNode(withName: "htJMBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMBDew(on root: SCNNode) {
        if root.childNode(withName: "htJMBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMBStone(on root: SCNNode) {
        if root.childNode(withName: "htJMBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMBBase(on root: SCNNode) {
        if root.childNode(withName: "htJMBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMBShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softInkLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
