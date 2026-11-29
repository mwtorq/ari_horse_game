import SceneKit
import UIKit

/// Soft HT SoftHalterRopeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterRopeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRSBlooms(on: root)
        addHRSStems(on: root)
        addHRSLeaves(on: root)
        addHRSBees(on: root)
        addHRSDew(on: root)
        addHRSGrass(on: root)
        addHRSButterfly(on: root)
        addHRSStone(on: root)
        addHRSSoil(on: root)
        addHRSCloth(on: root)
        addHRSBase(on: root)
        addHRSShadow(on: root)
        polishSoftHalterRopeMossCrestMaterials(on: root)
    }

    private static func addHRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterRopeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRSStems(on root: SCNNode) {
        if root.childNode(withName: "htHRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterRopeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterRopeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRSBees(on root: SCNNode) {
        if root.childNode(withName: "htHRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterRopeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRSDew(on root: SCNNode) {
        if root.childNode(withName: "htHRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterRopeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterRopeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterRopeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRSStone(on root: SCNNode) {
        if root.childNode(withName: "htHRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterRopeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterRopeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterRopeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRSBase(on root: SCNNode) {
        if root.childNode(withName: "htHRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterRopeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHalterRopeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterRopeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
