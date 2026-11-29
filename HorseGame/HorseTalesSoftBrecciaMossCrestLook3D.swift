import SceneKit
import UIKit

/// Soft HT SoftBrecciaMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrecciaMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOguBlooms(on: root)
        addOguStems(on: root)
        addOguLeaves(on: root)
        addOguBees(on: root)
        addOguDew(on: root)
        addOguGrass(on: root)
        addOguButterfly(on: root)
        addOguStone(on: root)
        addOguSoil(on: root)
        addOguCloth(on: root)
        addOguBase(on: root)
        addOguShadow(on: root)
        polishSoftBrecciaMossCrestMaterials(on: root)
    }

    private static func addOguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrecciaMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOguStems(on root: SCNNode) {
        if root.childNode(withName: "htOguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrecciaMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrecciaMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOguBees(on root: SCNNode) {
        if root.childNode(withName: "htOguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrecciaMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOguDew(on root: SCNNode) {
        if root.childNode(withName: "htOguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrecciaMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOguGrass(on root: SCNNode) {
        if root.childNode(withName: "htOguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrecciaMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrecciaMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOguStone(on root: SCNNode) {
        if root.childNode(withName: "htOguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrecciaMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOguSoil(on root: SCNNode) {
        if root.childNode(withName: "htOguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrecciaMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOguCloth(on root: SCNNode) {
        if root.childNode(withName: "htOguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrecciaMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOguBase(on root: SCNNode) {
        if root.childNode(withName: "htOguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrecciaMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOguShadow(on root: SCNNode) {
        if root.childNode(withName: "htOguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOguShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBrecciaMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrecciaMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
