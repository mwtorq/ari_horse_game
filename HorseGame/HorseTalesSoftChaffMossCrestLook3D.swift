import SceneKit
import UIKit

/// Soft HT SoftChaffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChaffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGtiBlooms(on: root)
        addGtiStems(on: root)
        addGtiLeaves(on: root)
        addGtiBees(on: root)
        addGtiDew(on: root)
        addGtiGrass(on: root)
        addGtiButterfly(on: root)
        addGtiStone(on: root)
        addGtiSoil(on: root)
        addGtiCloth(on: root)
        addGtiBase(on: root)
        addGtiShadow(on: root)
        polishSoftChaffMossCrestMaterials(on: root)
    }

    private static func addGtiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGtiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChaffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtiStems(on root: SCNNode) {
        if root.childNode(withName: "htGtiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChaffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGtiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChaffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGtiBees(on root: SCNNode) {
        if root.childNode(withName: "htGtiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChaffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtiDew(on root: SCNNode) {
        if root.childNode(withName: "htGtiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChaffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGtiGrass(on root: SCNNode) {
        if root.childNode(withName: "htGtiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChaffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGtiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGtiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChaffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtiStone(on root: SCNNode) {
        if root.childNode(withName: "htGtiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChaffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtiSoil(on root: SCNNode) {
        if root.childNode(withName: "htGtiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChaffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtiCloth(on root: SCNNode) {
        if root.childNode(withName: "htGtiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChaffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtiBase(on root: SCNNode) {
        if root.childNode(withName: "htGtiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChaffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtiShadow(on root: SCNNode) {
        if root.childNode(withName: "htGtiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtiShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChaffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChaffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
