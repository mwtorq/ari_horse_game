import SceneKit
import UIKit

/// Soft HT SoftTremellaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTremellaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrjBlooms(on: root)
        addTrjStems(on: root)
        addTrjLeaves(on: root)
        addTrjBees(on: root)
        addTrjDew(on: root)
        addTrjGrass(on: root)
        addTrjButterfly(on: root)
        addTrjStone(on: root)
        addTrjSoil(on: root)
        addTrjCloth(on: root)
        addTrjBase(on: root)
        addTrjShadow(on: root)
        polishSoftTremellaCrestMaterials(on: root)
    }

    private static func addTrjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTremellaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrjStems(on root: SCNNode) {
        if root.childNode(withName: "htTrjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTremellaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTremellaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrjBees(on root: SCNNode) {
        if root.childNode(withName: "htTrjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTremellaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrjDew(on root: SCNNode) {
        if root.childNode(withName: "htTrjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTremellaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrjGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTremellaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTremellaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrjStone(on root: SCNNode) {
        if root.childNode(withName: "htTrjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTremellaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrjSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTremellaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrjCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTremellaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrjBase(on root: SCNNode) {
        if root.childNode(withName: "htTrjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTremellaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrjShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTremellaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTremellaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
