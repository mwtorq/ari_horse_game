import SceneKit
import UIKit

/// Soft HT SoftFrogSupportMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrogSupportMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCJFBlooms(on: root)
        addCJFStems(on: root)
        addCJFLeaves(on: root)
        addCJFBees(on: root)
        addCJFDew(on: root)
        addCJFGrass(on: root)
        addCJFButterfly(on: root)
        addCJFStone(on: root)
        addCJFSoil(on: root)
        addCJFCloth(on: root)
        addCJFBase(on: root)
        addCJFShadow(on: root)
        polishSoftFrogSupportMossCrestMaterials(on: root)
    }

    private static func addCJFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCJFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrogSupportMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJFStems(on root: SCNNode) {
        if root.childNode(withName: "htCJFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrogSupportMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCJFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrogSupportMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCJFBees(on root: SCNNode) {
        if root.childNode(withName: "htCJFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrogSupportMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJFDew(on root: SCNNode) {
        if root.childNode(withName: "htCJFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrogSupportMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCJFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCJFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrogSupportMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCJFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCJFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrogSupportMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCJFStone(on root: SCNNode) {
        if root.childNode(withName: "htCJFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrogSupportMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCJFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCJFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrogSupportMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCJFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrogSupportMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJFBase(on root: SCNNode) {
        if root.childNode(withName: "htCJFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrogSupportMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCJFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCJFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCJFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFrogSupportMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrogSupportMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
