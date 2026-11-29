import SceneKit
import UIKit

/// Soft HT SoftVolteConeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVolteConeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAABlooms(on: root)
        addBAAStems(on: root)
        addBAALeaves(on: root)
        addBAABees(on: root)
        addBAADew(on: root)
        addBAAGrass(on: root)
        addBAAButterfly(on: root)
        addBAAStone(on: root)
        addBAASoil(on: root)
        addBAACloth(on: root)
        addBAABase(on: root)
        addBAAShadow(on: root)
        polishSoftVolteConeMossCrestMaterials(on: root)
    }

    private static func addBAABlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softVolteConeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAAStems(on root: SCNNode) {
        if root.childNode(withName: "htBAAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softVolteConeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAALeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softVolteConeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAABees(on root: SCNNode) {
        if root.childNode(withName: "htBAABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softVolteConeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAADew(on root: SCNNode) {
        if root.childNode(withName: "htBAADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softVolteConeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAAGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softVolteConeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softVolteConeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAAStone(on root: SCNNode) {
        if root.childNode(withName: "htBAAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softVolteConeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAASoil(on root: SCNNode) {
        if root.childNode(withName: "htBAASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVolteConeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAACloth(on root: SCNNode) {
        if root.childNode(withName: "htBAACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVolteConeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAABase(on root: SCNNode) {
        if root.childNode(withName: "htBAABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVolteConeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAAShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softVolteConeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVolteConeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
