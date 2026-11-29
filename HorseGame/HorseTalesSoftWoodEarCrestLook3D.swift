import SceneKit
import UIKit

/// Soft HT SoftWoodEarCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodEarCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWoeBlooms(on: root)
        addWoeStems(on: root)
        addWoeLeaves(on: root)
        addWoeBees(on: root)
        addWoeDew(on: root)
        addWoeGrass(on: root)
        addWoeButterfly(on: root)
        addWoeStone(on: root)
        addWoeSoil(on: root)
        addWoeCloth(on: root)
        addWoeBase(on: root)
        addWoeShadow(on: root)
        polishSoftWoodEarCrestMaterials(on: root)
    }

    private static func addWoeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWoeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodEarCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoeStems(on root: SCNNode) {
        if root.childNode(withName: "htWoeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodEarCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWoeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWoeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodEarCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWoeBees(on root: SCNNode) {
        if root.childNode(withName: "htWoeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodEarCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoeDew(on root: SCNNode) {
        if root.childNode(withName: "htWoeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodEarCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWoeGrass(on root: SCNNode) {
        if root.childNode(withName: "htWoeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodEarCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWoeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWoeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodEarCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWoeStone(on root: SCNNode) {
        if root.childNode(withName: "htWoeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodEarCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWoeSoil(on root: SCNNode) {
        if root.childNode(withName: "htWoeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodEarCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoeCloth(on root: SCNNode) {
        if root.childNode(withName: "htWoeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodEarCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoeBase(on root: SCNNode) {
        if root.childNode(withName: "htWoeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodEarCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWoeShadow(on root: SCNNode) {
        if root.childNode(withName: "htWoeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWoeShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWoodEarCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodEarCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
