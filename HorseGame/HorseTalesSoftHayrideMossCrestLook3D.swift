import SceneKit
import UIKit

/// Soft HT SoftHayrideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayrideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSqjBlooms(on: root)
        addSqjStems(on: root)
        addSqjLeaves(on: root)
        addSqjBees(on: root)
        addSqjDew(on: root)
        addSqjGrass(on: root)
        addSqjButterfly(on: root)
        addSqjStone(on: root)
        addSqjSoil(on: root)
        addSqjCloth(on: root)
        addSqjBase(on: root)
        addSqjShadow(on: root)
        polishSoftHayrideMossCrestMaterials(on: root)
    }

    private static func addSqjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSqjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayrideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqjStems(on root: SCNNode) {
        if root.childNode(withName: "htSqjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayrideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSqjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayrideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSqjBees(on root: SCNNode) {
        if root.childNode(withName: "htSqjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayrideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqjDew(on root: SCNNode) {
        if root.childNode(withName: "htSqjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayrideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSqjGrass(on root: SCNNode) {
        if root.childNode(withName: "htSqjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayrideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSqjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSqjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayrideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSqjStone(on root: SCNNode) {
        if root.childNode(withName: "htSqjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayrideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSqjSoil(on root: SCNNode) {
        if root.childNode(withName: "htSqjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayrideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqjCloth(on root: SCNNode) {
        if root.childNode(withName: "htSqjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayrideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqjBase(on root: SCNNode) {
        if root.childNode(withName: "htSqjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayrideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSqjShadow(on root: SCNNode) {
        if root.childNode(withName: "htSqjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSqjShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHayrideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayrideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
