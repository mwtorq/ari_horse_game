import SceneKit
import UIKit

/// Soft HT SoftPrairieSmokeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSmokeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPscBlooms(on: root)
        addPscStems(on: root)
        addPscLeaves(on: root)
        addPscBees(on: root)
        addPscDew(on: root)
        addPscGrass(on: root)
        addPscButterfly(on: root)
        addPscStone(on: root)
        addPscSoil(on: root)
        addPscCloth(on: root)
        addPscBase(on: root)
        addPscShadow(on: root)
        polishSoftPrairieSmokeCrestMaterials(on: root)
    }

    private static func addPscBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPscBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSmokeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPscStems(on root: SCNNode) {
        if root.childNode(withName: "htPscStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSmokeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPscLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPscLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSmokeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPscBees(on root: SCNNode) {
        if root.childNode(withName: "htPscBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSmokeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPscDew(on root: SCNNode) {
        if root.childNode(withName: "htPscDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSmokeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPscGrass(on root: SCNNode) {
        if root.childNode(withName: "htPscGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSmokeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPscButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPscButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSmokeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPscStone(on root: SCNNode) {
        if root.childNode(withName: "htPscStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSmokeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPscSoil(on root: SCNNode) {
        if root.childNode(withName: "htPscSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieSmokeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPscCloth(on root: SCNNode) {
        if root.childNode(withName: "htPscCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieSmokeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPscBase(on root: SCNNode) {
        if root.childNode(withName: "htPscBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieSmokeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPscShadow(on root: SCNNode) {
        if root.childNode(withName: "htPscShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPscShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPrairieSmokeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSmokeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
