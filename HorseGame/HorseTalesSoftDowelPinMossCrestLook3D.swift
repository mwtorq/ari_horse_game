import SceneKit
import UIKit

/// Soft HT SoftDowelPinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDowelPinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQGBlooms(on: root)
        addCQGStems(on: root)
        addCQGLeaves(on: root)
        addCQGBees(on: root)
        addCQGDew(on: root)
        addCQGGrass(on: root)
        addCQGButterfly(on: root)
        addCQGStone(on: root)
        addCQGSoil(on: root)
        addCQGCloth(on: root)
        addCQGBase(on: root)
        addCQGShadow(on: root)
        polishSoftDowelPinMossCrestMaterials(on: root)
    }

    private static func addCQGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDowelPinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQGStems(on root: SCNNode) {
        if root.childNode(withName: "htCQGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDowelPinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDowelPinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQGBees(on root: SCNNode) {
        if root.childNode(withName: "htCQGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDowelPinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQGDew(on root: SCNNode) {
        if root.childNode(withName: "htCQGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDowelPinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDowelPinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDowelPinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQGStone(on root: SCNNode) {
        if root.childNode(withName: "htCQGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDowelPinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDowelPinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDowelPinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQGBase(on root: SCNNode) {
        if root.childNode(withName: "htCQGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDowelPinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDowelPinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDowelPinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
