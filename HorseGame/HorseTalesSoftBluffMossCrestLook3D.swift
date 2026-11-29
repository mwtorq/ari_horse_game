import SceneKit
import UIKit

/// Soft HT SoftBluffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDciBlooms(on: root)
        addDciStems(on: root)
        addDciLeaves(on: root)
        addDciBees(on: root)
        addDciDew(on: root)
        addDciGrass(on: root)
        addDciButterfly(on: root)
        addDciStone(on: root)
        addDciSoil(on: root)
        addDciCloth(on: root)
        addDciBase(on: root)
        addDciShadow(on: root)
        polishSoftBluffMossCrestMaterials(on: root)
    }

    private static func addDciBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDciBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDciStems(on root: SCNNode) {
        if root.childNode(withName: "htDciStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDciLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDciLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDciBees(on root: SCNNode) {
        if root.childNode(withName: "htDciBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDciDew(on root: SCNNode) {
        if root.childNode(withName: "htDciDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDciGrass(on root: SCNNode) {
        if root.childNode(withName: "htDciGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDciButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDciButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDciStone(on root: SCNNode) {
        if root.childNode(withName: "htDciStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDciSoil(on root: SCNNode) {
        if root.childNode(withName: "htDciSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDciCloth(on root: SCNNode) {
        if root.childNode(withName: "htDciCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDciBase(on root: SCNNode) {
        if root.childNode(withName: "htDciBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDciShadow(on root: SCNNode) {
        if root.childNode(withName: "htDciShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDciShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
