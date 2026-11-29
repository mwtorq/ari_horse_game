import SceneKit
import UIKit

/// Soft HT SoftLimestoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLimestoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJguBlooms(on: root)
        addJguStems(on: root)
        addJguLeaves(on: root)
        addJguBees(on: root)
        addJguDew(on: root)
        addJguGrass(on: root)
        addJguButterfly(on: root)
        addJguStone(on: root)
        addJguSoil(on: root)
        addJguCloth(on: root)
        addJguBase(on: root)
        addJguShadow(on: root)
        polishSoftLimestoneMossCrestMaterials(on: root)
    }

    private static func addJguBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJguBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLimestoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJguStems(on root: SCNNode) {
        if root.childNode(withName: "htJguStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLimestoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJguLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJguLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLimestoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJguBees(on root: SCNNode) {
        if root.childNode(withName: "htJguBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLimestoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJguDew(on root: SCNNode) {
        if root.childNode(withName: "htJguDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLimestoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJguGrass(on root: SCNNode) {
        if root.childNode(withName: "htJguGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLimestoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJguButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJguButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLimestoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJguStone(on root: SCNNode) {
        if root.childNode(withName: "htJguStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLimestoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJguSoil(on root: SCNNode) {
        if root.childNode(withName: "htJguSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJguCloth(on root: SCNNode) {
        if root.childNode(withName: "htJguCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJguBase(on root: SCNNode) {
        if root.childNode(withName: "htJguBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJguShadow(on root: SCNNode) {
        if root.childNode(withName: "htJguShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJguShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLimestoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLimestoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
