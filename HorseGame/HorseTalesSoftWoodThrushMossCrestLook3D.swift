import SceneKit
import UIKit

/// Soft HT SoftWoodThrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodThrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIGBlooms(on: root)
        addBIGStems(on: root)
        addBIGLeaves(on: root)
        addBIGBees(on: root)
        addBIGDew(on: root)
        addBIGGrass(on: root)
        addBIGButterfly(on: root)
        addBIGStone(on: root)
        addBIGSoil(on: root)
        addBIGCloth(on: root)
        addBIGBase(on: root)
        addBIGShadow(on: root)
        polishSoftWoodThrushMossCrestMaterials(on: root)
    }

    private static func addBIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodThrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIGStems(on root: SCNNode) {
        if root.childNode(withName: "htBIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodThrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodThrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIGBees(on root: SCNNode) {
        if root.childNode(withName: "htBIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodThrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIGDew(on root: SCNNode) {
        if root.childNode(withName: "htBIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodThrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodThrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodThrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIGStone(on root: SCNNode) {
        if root.childNode(withName: "htBIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodThrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodThrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodThrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIGBase(on root: SCNNode) {
        if root.childNode(withName: "htBIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodThrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodThrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodThrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
