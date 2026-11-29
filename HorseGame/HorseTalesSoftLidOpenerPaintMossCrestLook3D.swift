import SceneKit
import UIKit

/// Soft HT SoftLidOpenerPaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidOpenerPaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEPQBlooms(on: root)
        addEPQStems(on: root)
        addEPQLeaves(on: root)
        addEPQBees(on: root)
        addEPQDew(on: root)
        addEPQGrass(on: root)
        addEPQButterfly(on: root)
        addEPQStone(on: root)
        addEPQSoil(on: root)
        addEPQCloth(on: root)
        addEPQBase(on: root)
        addEPQShadow(on: root)
        polishSoftLidOpenerPaintMossCrestMaterials(on: root)
    }

    private static func addEPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidOpenerPaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPQStems(on root: SCNNode) {
        if root.childNode(withName: "htEPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidOpenerPaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidOpenerPaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEPQBees(on root: SCNNode) {
        if root.childNode(withName: "htEPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidOpenerPaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPQDew(on root: SCNNode) {
        if root.childNode(withName: "htEPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidOpenerPaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidOpenerPaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidOpenerPaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEPQStone(on root: SCNNode) {
        if root.childNode(withName: "htEPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidOpenerPaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidOpenerPaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidOpenerPaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPQBase(on root: SCNNode) {
        if root.childNode(withName: "htEPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidOpenerPaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEPQShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLidOpenerPaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidOpenerPaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
