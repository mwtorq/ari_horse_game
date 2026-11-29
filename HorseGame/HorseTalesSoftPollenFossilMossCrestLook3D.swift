import SceneKit
import UIKit

/// Soft HT SoftPollenFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPollenFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFmjBlooms(on: root)
        addFmjStems(on: root)
        addFmjLeaves(on: root)
        addFmjBees(on: root)
        addFmjDew(on: root)
        addFmjGrass(on: root)
        addFmjButterfly(on: root)
        addFmjStone(on: root)
        addFmjSoil(on: root)
        addFmjCloth(on: root)
        addFmjBase(on: root)
        addFmjShadow(on: root)
        polishSoftPollenFossilMossCrestMaterials(on: root)
    }

    private static func addFmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPollenFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmjStems(on root: SCNNode) {
        if root.childNode(withName: "htFmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPollenFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPollenFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFmjBees(on root: SCNNode) {
        if root.childNode(withName: "htFmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPollenFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmjDew(on root: SCNNode) {
        if root.childNode(withName: "htFmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPollenFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htFmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPollenFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPollenFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFmjStone(on root: SCNNode) {
        if root.childNode(withName: "htFmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPollenFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htFmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPollenFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htFmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPollenFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmjBase(on root: SCNNode) {
        if root.childNode(withName: "htFmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPollenFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htFmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFmjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPollenFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPollenFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
