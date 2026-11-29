import SceneKit
import UIKit

/// Soft HT SoftBadlandsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadlandsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBieBlooms(on: root)
        addBieStems(on: root)
        addBieLeaves(on: root)
        addBieBees(on: root)
        addBieDew(on: root)
        addBieGrass(on: root)
        addBieButterfly(on: root)
        addBieStone(on: root)
        addBieSoil(on: root)
        addBieCloth(on: root)
        addBieBase(on: root)
        addBieShadow(on: root)
        polishSoftBadlandsMossCrestMaterials(on: root)
    }

    private static func addBieBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBieBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadlandsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBieStems(on root: SCNNode) {
        if root.childNode(withName: "htBieStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadlandsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBieLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBieLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadlandsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBieBees(on root: SCNNode) {
        if root.childNode(withName: "htBieBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadlandsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBieDew(on root: SCNNode) {
        if root.childNode(withName: "htBieDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadlandsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBieGrass(on root: SCNNode) {
        if root.childNode(withName: "htBieGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadlandsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBieButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBieButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadlandsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBieStone(on root: SCNNode) {
        if root.childNode(withName: "htBieStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadlandsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBieSoil(on root: SCNNode) {
        if root.childNode(withName: "htBieSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadlandsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBieCloth(on root: SCNNode) {
        if root.childNode(withName: "htBieCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadlandsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBieBase(on root: SCNNode) {
        if root.childNode(withName: "htBieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadlandsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBieShadow(on root: SCNNode) {
        if root.childNode(withName: "htBieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBieShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBadlandsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadlandsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
