import SceneKit
import UIKit

/// Soft HT SoftWagonBrakeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWagonBrakeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBFBlooms(on: root)
        addCBFStems(on: root)
        addCBFLeaves(on: root)
        addCBFBees(on: root)
        addCBFDew(on: root)
        addCBFGrass(on: root)
        addCBFButterfly(on: root)
        addCBFStone(on: root)
        addCBFSoil(on: root)
        addCBFCloth(on: root)
        addCBFBase(on: root)
        addCBFShadow(on: root)
        polishSoftWagonBrakeMossCrestMaterials(on: root)
    }

    private static func addCBFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWagonBrakeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBFStems(on root: SCNNode) {
        if root.childNode(withName: "htCBFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWagonBrakeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWagonBrakeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBFBees(on root: SCNNode) {
        if root.childNode(withName: "htCBFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWagonBrakeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBFDew(on root: SCNNode) {
        if root.childNode(withName: "htCBFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWagonBrakeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBFGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWagonBrakeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWagonBrakeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBFStone(on root: SCNNode) {
        if root.childNode(withName: "htCBFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWagonBrakeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBFSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonBrakeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBFCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonBrakeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBFBase(on root: SCNNode) {
        if root.childNode(withName: "htCBFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonBrakeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBFShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBFShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWagonBrakeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWagonBrakeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
