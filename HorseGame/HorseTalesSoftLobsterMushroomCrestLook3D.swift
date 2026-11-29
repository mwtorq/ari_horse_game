import SceneKit
import UIKit

/// Soft HT SoftLobsterMushroomCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLobsterMushroomCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLocBlooms(on: root)
        addLocStems(on: root)
        addLocLeaves(on: root)
        addLocBees(on: root)
        addLocDew(on: root)
        addLocGrass(on: root)
        addLocButterfly(on: root)
        addLocStone(on: root)
        addLocSoil(on: root)
        addLocCloth(on: root)
        addLocBase(on: root)
        addLocShadow(on: root)
        polishSoftLobsterMushroomCrestMaterials(on: root)
    }

    private static func addLocBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLocBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softLobsterMushroomCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLocStems(on root: SCNNode) {
        if root.childNode(withName: "htLocStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softLobsterMushroomCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLocLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLocLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softLobsterMushroomCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLocBees(on root: SCNNode) {
        if root.childNode(withName: "htLocBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softLobsterMushroomCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLocDew(on root: SCNNode) {
        if root.childNode(withName: "htLocDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softLobsterMushroomCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLocGrass(on root: SCNNode) {
        if root.childNode(withName: "htLocGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softLobsterMushroomCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLocButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLocButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softLobsterMushroomCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLocStone(on root: SCNNode) {
        if root.childNode(withName: "htLocStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softLobsterMushroomCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLocSoil(on root: SCNNode) {
        if root.childNode(withName: "htLocSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLobsterMushroomCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLocCloth(on root: SCNNode) {
        if root.childNode(withName: "htLocCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLobsterMushroomCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLocBase(on root: SCNNode) {
        if root.childNode(withName: "htLocBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLobsterMushroomCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLocShadow(on root: SCNNode) {
        if root.childNode(withName: "htLocShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLocShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softLobsterMushroomCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLobsterMushroomCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
