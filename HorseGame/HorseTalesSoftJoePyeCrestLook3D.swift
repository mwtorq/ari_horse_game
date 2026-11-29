import SceneKit
import UIKit

/// Soft HT SoftJoePyeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJoePyeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJpcBlooms(on: root)
        addJpcStems(on: root)
        addJpcLeaves(on: root)
        addJpcBees(on: root)
        addJpcDew(on: root)
        addJpcGrass(on: root)
        addJpcButterfly(on: root)
        addJpcStone(on: root)
        addJpcSoil(on: root)
        addJpcCloth(on: root)
        addJpcBase(on: root)
        addJpcShadow(on: root)
        polishSoftJoePyeCrestMaterials(on: root)
    }

    private static func addJpcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJpcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softJoePyeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpcStems(on root: SCNNode) {
        if root.childNode(withName: "htJpcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softJoePyeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJpcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softJoePyeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJpcBees(on root: SCNNode) {
        if root.childNode(withName: "htJpcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softJoePyeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpcDew(on root: SCNNode) {
        if root.childNode(withName: "htJpcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softJoePyeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJpcGrass(on root: SCNNode) {
        if root.childNode(withName: "htJpcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softJoePyeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJpcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJpcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softJoePyeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJpcStone(on root: SCNNode) {
        if root.childNode(withName: "htJpcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softJoePyeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJpcSoil(on root: SCNNode) {
        if root.childNode(withName: "htJpcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJoePyeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpcCloth(on root: SCNNode) {
        if root.childNode(withName: "htJpcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJoePyeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpcBase(on root: SCNNode) {
        if root.childNode(withName: "htJpcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJoePyeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJpcShadow(on root: SCNNode) {
        if root.childNode(withName: "htJpcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJpcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softJoePyeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJoePyeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
