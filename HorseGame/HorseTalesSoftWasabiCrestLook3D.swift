import SceneKit
import UIKit

/// Soft HT SoftWasabiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWasabiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWscBlooms(on: root)
        addWscStems(on: root)
        addWscLeaves(on: root)
        addWscBees(on: root)
        addWscDew(on: root)
        addWscGrass(on: root)
        addWscButterfly(on: root)
        addWscStone(on: root)
        addWscSoil(on: root)
        addWscCloth(on: root)
        addWscBase(on: root)
        addWscShadow(on: root)
        polishSoftWasabiCrestMaterials(on: root)
    }

    private static func addWscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWasabiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWscStems(on root: SCNNode) {
        if root.childNode(withName: "htWscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWasabiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWasabiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWscBees(on root: SCNNode) {
        if root.childNode(withName: "htWscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWasabiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWscDew(on root: SCNNode) {
        if root.childNode(withName: "htWscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWasabiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWscGrass(on root: SCNNode) {
        if root.childNode(withName: "htWscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWasabiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWasabiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWscStone(on root: SCNNode) {
        if root.childNode(withName: "htWscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWasabiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWscSoil(on root: SCNNode) {
        if root.childNode(withName: "htWscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWasabiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWscCloth(on root: SCNNode) {
        if root.childNode(withName: "htWscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWasabiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWscBase(on root: SCNNode) {
        if root.childNode(withName: "htWscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWasabiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWscShadow(on root: SCNNode) {
        if root.childNode(withName: "htWscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWscShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWasabiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWasabiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
