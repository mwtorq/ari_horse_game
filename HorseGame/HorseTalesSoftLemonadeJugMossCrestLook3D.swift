import SceneKit
import UIKit

/// Soft HT SoftLemonadeJugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonadeJugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbuBlooms(on: root)
        addRbuStems(on: root)
        addRbuLeaves(on: root)
        addRbuBees(on: root)
        addRbuDew(on: root)
        addRbuGrass(on: root)
        addRbuButterfly(on: root)
        addRbuStone(on: root)
        addRbuSoil(on: root)
        addRbuCloth(on: root)
        addRbuBase(on: root)
        addRbuShadow(on: root)
        polishSoftLemonadeJugMossCrestMaterials(on: root)
    }

    private static func addRbuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonadeJugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbuStems(on root: SCNNode) {
        if root.childNode(withName: "htRbuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonadeJugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonadeJugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbuBees(on root: SCNNode) {
        if root.childNode(withName: "htRbuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonadeJugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbuDew(on root: SCNNode) {
        if root.childNode(withName: "htRbuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonadeJugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbuGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonadeJugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonadeJugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbuStone(on root: SCNNode) {
        if root.childNode(withName: "htRbuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonadeJugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbuSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLemonadeJugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbuCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLemonadeJugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbuBase(on root: SCNNode) {
        if root.childNode(withName: "htRbuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLemonadeJugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbuShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbuShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLemonadeJugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonadeJugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
