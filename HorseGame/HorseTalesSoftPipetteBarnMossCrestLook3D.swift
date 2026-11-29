import SceneKit
import UIKit

/// Soft HT SoftPipetteBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipetteBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCBBlooms(on: root)
        addGCBStems(on: root)
        addGCBLeaves(on: root)
        addGCBBees(on: root)
        addGCBDew(on: root)
        addGCBGrass(on: root)
        addGCBButterfly(on: root)
        addGCBStone(on: root)
        addGCBSoil(on: root)
        addGCBCloth(on: root)
        addGCBBase(on: root)
        addGCBShadow(on: root)
        polishSoftPipetteBarnMossCrestMaterials(on: root)
    }

    private static func addGCBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipetteBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCBStems(on root: SCNNode) {
        if root.childNode(withName: "htGCBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipetteBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipetteBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCBBees(on root: SCNNode) {
        if root.childNode(withName: "htGCBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipetteBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCBDew(on root: SCNNode) {
        if root.childNode(withName: "htGCBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipetteBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipetteBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipetteBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCBStone(on root: SCNNode) {
        if root.childNode(withName: "htGCBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipetteBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipetteBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipetteBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCBBase(on root: SCNNode) {
        if root.childNode(withName: "htGCBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipetteBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softPipetteBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipetteBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
