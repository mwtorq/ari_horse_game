import SceneKit
import UIKit

/// Soft HT SoftHalterSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHSFBlooms(on: root)
        addHSFStems(on: root)
        addHSFLeaves(on: root)
        addHSFBees(on: root)
        addHSFDew(on: root)
        addHSFGrass(on: root)
        addHSFButterfly(on: root)
        addHSFStone(on: root)
        addHSFSoil(on: root)
        addHSFCloth(on: root)
        addHSFBase(on: root)
        addHSFShadow(on: root)
        polishSoftHalterSizeMossCrestMaterials(on: root)
    }

    private static func addHSFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHSFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSFStems(on root: SCNNode) {
        if root.childNode(withName: "htHSFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHSFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHSFBees(on root: SCNNode) {
        if root.childNode(withName: "htHSFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSFDew(on root: SCNNode) {
        if root.childNode(withName: "htHSFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHSFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHSFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHSFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHSFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHSFStone(on root: SCNNode) {
        if root.childNode(withName: "htHSFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHSFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHSFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHSFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSFBase(on root: SCNNode) {
        if root.childNode(withName: "htHSFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHSFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHSFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHSFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHalterSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
