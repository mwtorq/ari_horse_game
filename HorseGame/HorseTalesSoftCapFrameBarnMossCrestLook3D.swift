import SceneKit
import UIKit

/// Soft HT SoftCapFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXBBlooms(on: root)
        addJXBStems(on: root)
        addJXBLeaves(on: root)
        addJXBBees(on: root)
        addJXBDew(on: root)
        addJXBGrass(on: root)
        addJXBButterfly(on: root)
        addJXBStone(on: root)
        addJXBSoil(on: root)
        addJXBCloth(on: root)
        addJXBBase(on: root)
        addJXBShadow(on: root)
        polishSoftCapFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJXBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXBStems(on root: SCNNode) {
        if root.childNode(withName: "htJXBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXBBees(on root: SCNNode) {
        if root.childNode(withName: "htJXBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXBDew(on root: SCNNode) {
        if root.childNode(withName: "htJXBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXBStone(on root: SCNNode) {
        if root.childNode(withName: "htJXBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXBBase(on root: SCNNode) {
        if root.childNode(withName: "htJXBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCapFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
