import SceneKit
import UIKit

/// Soft HT SoftSnapLatchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnapLatchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOLBlooms(on: root)
        addCOLStems(on: root)
        addCOLLeaves(on: root)
        addCOLBees(on: root)
        addCOLDew(on: root)
        addCOLGrass(on: root)
        addCOLButterfly(on: root)
        addCOLStone(on: root)
        addCOLSoil(on: root)
        addCOLCloth(on: root)
        addCOLBase(on: root)
        addCOLShadow(on: root)
        polishSoftSnapLatchMossCrestMaterials(on: root)
    }

    private static func addCOLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnapLatchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOLStems(on root: SCNNode) {
        if root.childNode(withName: "htCOLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnapLatchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnapLatchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOLBees(on root: SCNNode) {
        if root.childNode(withName: "htCOLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnapLatchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOLDew(on root: SCNNode) {
        if root.childNode(withName: "htCOLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnapLatchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnapLatchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnapLatchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOLStone(on root: SCNNode) {
        if root.childNode(withName: "htCOLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnapLatchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapLatchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapLatchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOLBase(on root: SCNNode) {
        if root.childNode(withName: "htCOLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapLatchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softSnapLatchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnapLatchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
