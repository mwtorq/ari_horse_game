import SceneKit
import UIKit

/// Soft HT SoftReachBarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReachBarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBHBlooms(on: root)
        addCBHStems(on: root)
        addCBHLeaves(on: root)
        addCBHBees(on: root)
        addCBHDew(on: root)
        addCBHGrass(on: root)
        addCBHButterfly(on: root)
        addCBHStone(on: root)
        addCBHSoil(on: root)
        addCBHCloth(on: root)
        addCBHBase(on: root)
        addCBHShadow(on: root)
        polishSoftReachBarMossCrestMaterials(on: root)
    }

    private static func addCBHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softReachBarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBHStems(on root: SCNNode) {
        if root.childNode(withName: "htCBHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softReachBarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softReachBarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBHBees(on root: SCNNode) {
        if root.childNode(withName: "htCBHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softReachBarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBHDew(on root: SCNNode) {
        if root.childNode(withName: "htCBHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softReachBarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softReachBarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softReachBarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBHStone(on root: SCNNode) {
        if root.childNode(withName: "htCBHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softReachBarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReachBarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReachBarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBHBase(on root: SCNNode) {
        if root.childNode(withName: "htCBHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReachBarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBHShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softReachBarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReachBarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
