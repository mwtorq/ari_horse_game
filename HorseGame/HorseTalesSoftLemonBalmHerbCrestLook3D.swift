import SceneKit
import UIKit

/// Soft HT SoftLemonBalmHerbCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonBalmHerbCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLbhBlooms(on: root)
        addLbhStems(on: root)
        addLbhLeaves(on: root)
        addLbhBees(on: root)
        addLbhDew(on: root)
        addLbhGrass(on: root)
        addLbhButterfly(on: root)
        addLbhStone(on: root)
        addLbhSoil(on: root)
        addLbhCloth(on: root)
        addLbhBase(on: root)
        addLbhShadow(on: root)
        polishSoftLemonBalmHerbCrestMaterials(on: root)
    }

    private static func addLbhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLbhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonBalmHerbCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbhStems(on root: SCNNode) {
        if root.childNode(withName: "htLbhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonBalmHerbCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLbhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonBalmHerbCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLbhBees(on root: SCNNode) {
        if root.childNode(withName: "htLbhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonBalmHerbCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbhDew(on root: SCNNode) {
        if root.childNode(withName: "htLbhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonBalmHerbCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLbhGrass(on root: SCNNode) {
        if root.childNode(withName: "htLbhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonBalmHerbCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLbhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLbhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonBalmHerbCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLbhStone(on root: SCNNode) {
        if root.childNode(withName: "htLbhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonBalmHerbCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLbhSoil(on root: SCNNode) {
        if root.childNode(withName: "htLbhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmHerbCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbhCloth(on root: SCNNode) {
        if root.childNode(withName: "htLbhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmHerbCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbhBase(on root: SCNNode) {
        if root.childNode(withName: "htLbhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmHerbCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLbhShadow(on root: SCNNode) {
        if root.childNode(withName: "htLbhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLbhShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLemonBalmHerbCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonBalmHerbCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
