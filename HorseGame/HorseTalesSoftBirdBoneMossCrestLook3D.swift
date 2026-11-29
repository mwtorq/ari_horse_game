import SceneKit
import UIKit

/// Soft HT SoftBirdBoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBirdBoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBmjBlooms(on: root)
        addBmjStems(on: root)
        addBmjLeaves(on: root)
        addBmjBees(on: root)
        addBmjDew(on: root)
        addBmjGrass(on: root)
        addBmjButterfly(on: root)
        addBmjStone(on: root)
        addBmjSoil(on: root)
        addBmjCloth(on: root)
        addBmjBase(on: root)
        addBmjShadow(on: root)
        polishSoftBirdBoneMossCrestMaterials(on: root)
    }

    private static func addBmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBirdBoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmjStems(on root: SCNNode) {
        if root.childNode(withName: "htBmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBirdBoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBirdBoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBmjBees(on root: SCNNode) {
        if root.childNode(withName: "htBmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBirdBoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmjDew(on root: SCNNode) {
        if root.childNode(withName: "htBmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBirdBoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htBmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBirdBoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBirdBoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBmjStone(on root: SCNNode) {
        if root.childNode(withName: "htBmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBirdBoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htBmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBirdBoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htBmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBirdBoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmjBase(on root: SCNNode) {
        if root.childNode(withName: "htBmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBirdBoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htBmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBmjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBirdBoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBirdBoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
