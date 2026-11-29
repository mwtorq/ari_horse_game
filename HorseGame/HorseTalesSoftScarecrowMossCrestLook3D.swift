import SceneKit
import UIKit

/// Soft HT SoftScarecrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScarecrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQwjBlooms(on: root)
        addQwjStems(on: root)
        addQwjLeaves(on: root)
        addQwjBees(on: root)
        addQwjDew(on: root)
        addQwjGrass(on: root)
        addQwjButterfly(on: root)
        addQwjStone(on: root)
        addQwjSoil(on: root)
        addQwjCloth(on: root)
        addQwjBase(on: root)
        addQwjShadow(on: root)
        polishSoftScarecrowMossCrestMaterials(on: root)
    }

    private static func addQwjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQwjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScarecrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwjStems(on root: SCNNode) {
        if root.childNode(withName: "htQwjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScarecrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQwjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScarecrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQwjBees(on root: SCNNode) {
        if root.childNode(withName: "htQwjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScarecrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwjDew(on root: SCNNode) {
        if root.childNode(withName: "htQwjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScarecrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQwjGrass(on root: SCNNode) {
        if root.childNode(withName: "htQwjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScarecrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQwjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQwjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScarecrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQwjStone(on root: SCNNode) {
        if root.childNode(withName: "htQwjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScarecrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQwjSoil(on root: SCNNode) {
        if root.childNode(withName: "htQwjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScarecrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwjCloth(on root: SCNNode) {
        if root.childNode(withName: "htQwjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScarecrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwjBase(on root: SCNNode) {
        if root.childNode(withName: "htQwjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScarecrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQwjShadow(on root: SCNNode) {
        if root.childNode(withName: "htQwjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQwjShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScarecrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScarecrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
