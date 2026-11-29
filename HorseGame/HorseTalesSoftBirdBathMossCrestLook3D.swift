import SceneKit
import UIKit

/// Soft HT SoftBirdBathMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdBathMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRwjBlooms(on: root)
        addRwjStems(on: root)
        addRwjLeaves(on: root)
        addRwjBees(on: root)
        addRwjDew(on: root)
        addRwjGrass(on: root)
        addRwjButterfly(on: root)
        addRwjStone(on: root)
        addRwjSoil(on: root)
        addRwjCloth(on: root)
        addRwjBase(on: root)
        addRwjShadow(on: root)
        polishSoftBirdBathMossCrestMaterials(on: root)
    }

    private static func addRwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdBathMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwjStems(on root: SCNNode) {
        if root.childNode(withName: "htRwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdBathMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdBathMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwjBees(on root: SCNNode) {
        if root.childNode(withName: "htRwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdBathMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwjDew(on root: SCNNode) {
        if root.childNode(withName: "htRwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdBathMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdBathMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdBathMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwjStone(on root: SCNNode) {
        if root.childNode(withName: "htRwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdBathMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwjBase(on root: SCNNode) {
        if root.childNode(withName: "htRwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBirdBathMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdBathMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
