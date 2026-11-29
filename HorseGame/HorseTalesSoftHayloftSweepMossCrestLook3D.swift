import SceneKit
import UIKit

/// Soft HT SoftHayloftSweepMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftSweepMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTXBlooms(on: root)
        addGTXStems(on: root)
        addGTXLeaves(on: root)
        addGTXBees(on: root)
        addGTXDew(on: root)
        addGTXGrass(on: root)
        addGTXButterfly(on: root)
        addGTXStone(on: root)
        addGTXSoil(on: root)
        addGTXCloth(on: root)
        addGTXBase(on: root)
        addGTXShadow(on: root)
        polishSoftHayloftSweepMossCrestMaterials(on: root)
    }

    private static func addGTXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftSweepMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTXStems(on root: SCNNode) {
        if root.childNode(withName: "htGTXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftSweepMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftSweepMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTXBees(on root: SCNNode) {
        if root.childNode(withName: "htGTXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftSweepMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTXDew(on root: SCNNode) {
        if root.childNode(withName: "htGTXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftSweepMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftSweepMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftSweepMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTXStone(on root: SCNNode) {
        if root.childNode(withName: "htGTXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftSweepMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftSweepMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftSweepMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTXBase(on root: SCNNode) {
        if root.childNode(withName: "htGTXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftSweepMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softHayloftSweepMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftSweepMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
