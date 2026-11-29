import SceneKit
import UIKit

/// Soft HT SoftBerryFlatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBerryFlatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFtjBlooms(on: root)
        addFtjStems(on: root)
        addFtjLeaves(on: root)
        addFtjBees(on: root)
        addFtjDew(on: root)
        addFtjGrass(on: root)
        addFtjButterfly(on: root)
        addFtjStone(on: root)
        addFtjSoil(on: root)
        addFtjCloth(on: root)
        addFtjBase(on: root)
        addFtjShadow(on: root)
        polishSoftBerryFlatMossCrestMaterials(on: root)
    }

    private static func addFtjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFtjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBerryFlatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtjStems(on root: SCNNode) {
        if root.childNode(withName: "htFtjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBerryFlatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFtjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBerryFlatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFtjBees(on root: SCNNode) {
        if root.childNode(withName: "htFtjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBerryFlatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtjDew(on root: SCNNode) {
        if root.childNode(withName: "htFtjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBerryFlatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFtjGrass(on root: SCNNode) {
        if root.childNode(withName: "htFtjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBerryFlatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFtjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFtjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBerryFlatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFtjStone(on root: SCNNode) {
        if root.childNode(withName: "htFtjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBerryFlatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFtjSoil(on root: SCNNode) {
        if root.childNode(withName: "htFtjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBerryFlatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtjCloth(on root: SCNNode) {
        if root.childNode(withName: "htFtjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBerryFlatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtjBase(on root: SCNNode) {
        if root.childNode(withName: "htFtjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBerryFlatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFtjShadow(on root: SCNNode) {
        if root.childNode(withName: "htFtjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFtjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBerryFlatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBerryFlatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
