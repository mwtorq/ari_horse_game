import SceneKit
import UIKit

/// Soft HT SoftSolorinaCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSolorinaCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPajBlooms(on: root)
        addPajStems(on: root)
        addPajLeaves(on: root)
        addPajBees(on: root)
        addPajDew(on: root)
        addPajGrass(on: root)
        addPajButterfly(on: root)
        addPajStone(on: root)
        addPajSoil(on: root)
        addPajCloth(on: root)
        addPajBase(on: root)
        addPajShadow(on: root)
        polishSoftSolorinaCrestMaterials(on: root)
    }

    private static func addPajBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPajBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSolorinaCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPajStems(on root: SCNNode) {
        if root.childNode(withName: "htPajStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSolorinaCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPajLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPajLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSolorinaCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPajBees(on root: SCNNode) {
        if root.childNode(withName: "htPajBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSolorinaCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPajDew(on root: SCNNode) {
        if root.childNode(withName: "htPajDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSolorinaCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPajGrass(on root: SCNNode) {
        if root.childNode(withName: "htPajGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSolorinaCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPajButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPajButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSolorinaCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPajStone(on root: SCNNode) {
        if root.childNode(withName: "htPajStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSolorinaCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPajSoil(on root: SCNNode) {
        if root.childNode(withName: "htPajSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolorinaCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPajCloth(on root: SCNNode) {
        if root.childNode(withName: "htPajCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolorinaCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPajBase(on root: SCNNode) {
        if root.childNode(withName: "htPajBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolorinaCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPajShadow(on root: SCNNode) {
        if root.childNode(withName: "htPajShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPajShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSolorinaCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSolorinaCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
