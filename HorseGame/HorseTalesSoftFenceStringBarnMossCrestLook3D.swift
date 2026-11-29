import SceneKit
import UIKit

/// Soft HT SoftFenceStringBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceStringBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWBBlooms(on: root)
        addGWBStems(on: root)
        addGWBLeaves(on: root)
        addGWBBees(on: root)
        addGWBDew(on: root)
        addGWBGrass(on: root)
        addGWBButterfly(on: root)
        addGWBStone(on: root)
        addGWBSoil(on: root)
        addGWBCloth(on: root)
        addGWBBase(on: root)
        addGWBShadow(on: root)
        polishSoftFenceStringBarnMossCrestMaterials(on: root)
    }

    private static func addGWBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceStringBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWBStems(on root: SCNNode) {
        if root.childNode(withName: "htGWBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceStringBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceStringBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWBBees(on root: SCNNode) {
        if root.childNode(withName: "htGWBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceStringBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWBDew(on root: SCNNode) {
        if root.childNode(withName: "htGWBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceStringBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceStringBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceStringBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWBStone(on root: SCNNode) {
        if root.childNode(withName: "htGWBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceStringBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceStringBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceStringBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWBBase(on root: SCNNode) {
        if root.childNode(withName: "htGWBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceStringBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFenceStringBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceStringBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
