import SceneKit
import UIKit

/// Soft HT SoftNozzleDipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNozzleDipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEINBlooms(on: root)
        addEINStems(on: root)
        addEINLeaves(on: root)
        addEINBees(on: root)
        addEINDew(on: root)
        addEINGrass(on: root)
        addEINButterfly(on: root)
        addEINStone(on: root)
        addEINSoil(on: root)
        addEINCloth(on: root)
        addEINBase(on: root)
        addEINShadow(on: root)
        polishSoftNozzleDipMossCrestMaterials(on: root)
    }

    private static func addEINBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEINBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softNozzleDipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEINStems(on root: SCNNode) {
        if root.childNode(withName: "htEINStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softNozzleDipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEINLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEINLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softNozzleDipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEINBees(on root: SCNNode) {
        if root.childNode(withName: "htEINBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softNozzleDipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEINDew(on root: SCNNode) {
        if root.childNode(withName: "htEINDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softNozzleDipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEINGrass(on root: SCNNode) {
        if root.childNode(withName: "htEINGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softNozzleDipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEINButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEINButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softNozzleDipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEINStone(on root: SCNNode) {
        if root.childNode(withName: "htEINStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softNozzleDipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEINSoil(on root: SCNNode) {
        if root.childNode(withName: "htEINSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleDipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEINCloth(on root: SCNNode) {
        if root.childNode(withName: "htEINCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleDipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEINBase(on root: SCNNode) {
        if root.childNode(withName: "htEINBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleDipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEINShadow(on root: SCNNode) {
        if root.childNode(withName: "htEINShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEINShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softNozzleDipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNozzleDipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
