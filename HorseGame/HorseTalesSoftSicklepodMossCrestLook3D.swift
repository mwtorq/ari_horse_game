import SceneKit
import UIKit

/// Soft HT SoftSicklepodMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSicklepodMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABBBlooms(on: root)
        addABBStems(on: root)
        addABBLeaves(on: root)
        addABBBees(on: root)
        addABBDew(on: root)
        addABBGrass(on: root)
        addABBButterfly(on: root)
        addABBStone(on: root)
        addABBSoil(on: root)
        addABBCloth(on: root)
        addABBBase(on: root)
        addABBShadow(on: root)
        polishSoftSicklepodMossCrestMaterials(on: root)
    }

    private static func addABBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSicklepodMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABBStems(on root: SCNNode) {
        if root.childNode(withName: "htABBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSicklepodMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSicklepodMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABBBees(on root: SCNNode) {
        if root.childNode(withName: "htABBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSicklepodMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABBDew(on root: SCNNode) {
        if root.childNode(withName: "htABBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSicklepodMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABBGrass(on root: SCNNode) {
        if root.childNode(withName: "htABBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSicklepodMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSicklepodMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABBStone(on root: SCNNode) {
        if root.childNode(withName: "htABBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSicklepodMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABBSoil(on root: SCNNode) {
        if root.childNode(withName: "htABBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSicklepodMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABBCloth(on root: SCNNode) {
        if root.childNode(withName: "htABBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSicklepodMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABBBase(on root: SCNNode) {
        if root.childNode(withName: "htABBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSicklepodMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABBShadow(on root: SCNNode) {
        if root.childNode(withName: "htABBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSicklepodMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSicklepodMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
