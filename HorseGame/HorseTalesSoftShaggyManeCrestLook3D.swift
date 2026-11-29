import SceneKit
import UIKit

/// Soft HT SoftShaggyManeCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaggyManeCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addShgBlooms(on: root)
        addShgStems(on: root)
        addShgLeaves(on: root)
        addShgBees(on: root)
        addShgDew(on: root)
        addShgGrass(on: root)
        addShgButterfly(on: root)
        addShgStone(on: root)
        addShgSoil(on: root)
        addShgCloth(on: root)
        addShgBase(on: root)
        addShgShadow(on: root)
        polishSoftShaggyManeCrestMaterials(on: root)
    }

    private static func addShgBlooms(on root: SCNNode) {
        if root.childNode(withName: "htShgBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaggyManeCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShgStems(on root: SCNNode) {
        if root.childNode(withName: "htShgStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaggyManeCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShgLeaves(on root: SCNNode) {
        if root.childNode(withName: "htShgLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaggyManeCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addShgBees(on root: SCNNode) {
        if root.childNode(withName: "htShgBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaggyManeCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShgDew(on root: SCNNode) {
        if root.childNode(withName: "htShgDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaggyManeCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addShgGrass(on root: SCNNode) {
        if root.childNode(withName: "htShgGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaggyManeCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addShgButterfly(on root: SCNNode) {
        if root.childNode(withName: "htShgButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaggyManeCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addShgStone(on root: SCNNode) {
        if root.childNode(withName: "htShgStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaggyManeCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addShgSoil(on root: SCNNode) {
        if root.childNode(withName: "htShgSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaggyManeCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShgCloth(on root: SCNNode) {
        if root.childNode(withName: "htShgCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaggyManeCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShgBase(on root: SCNNode) {
        if root.childNode(withName: "htShgBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaggyManeCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addShgShadow(on root: SCNNode) {
        if root.childNode(withName: "htShgShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htShgShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softShaggyManeCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaggyManeCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
