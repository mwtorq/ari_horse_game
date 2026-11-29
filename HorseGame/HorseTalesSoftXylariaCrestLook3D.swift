import SceneKit
import UIKit

/// Soft HT SoftXylariaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXylariaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWawBlooms(on: root)
        addWawStems(on: root)
        addWawLeaves(on: root)
        addWawBees(on: root)
        addWawDew(on: root)
        addWawGrass(on: root)
        addWawButterfly(on: root)
        addWawStone(on: root)
        addWawSoil(on: root)
        addWawCloth(on: root)
        addWawBase(on: root)
        addWawShadow(on: root)
        polishSoftXylariaCrestMaterials(on: root)
    }

    private static func addWawBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWawBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softXylariaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWawStems(on root: SCNNode) {
        if root.childNode(withName: "htWawStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softXylariaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWawLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWawLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softXylariaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWawBees(on root: SCNNode) {
        if root.childNode(withName: "htWawBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softXylariaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWawDew(on root: SCNNode) {
        if root.childNode(withName: "htWawDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softXylariaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWawGrass(on root: SCNNode) {
        if root.childNode(withName: "htWawGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softXylariaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWawButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWawButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softXylariaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWawStone(on root: SCNNode) {
        if root.childNode(withName: "htWawStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softXylariaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWawSoil(on root: SCNNode) {
        if root.childNode(withName: "htWawSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylariaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWawCloth(on root: SCNNode) {
        if root.childNode(withName: "htWawCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylariaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWawBase(on root: SCNNode) {
        if root.childNode(withName: "htWawBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylariaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWawShadow(on root: SCNNode) {
        if root.childNode(withName: "htWawShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWawShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softXylariaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXylariaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
