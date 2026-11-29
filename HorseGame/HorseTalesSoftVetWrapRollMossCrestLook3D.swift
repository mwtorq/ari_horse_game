import SceneKit
import UIKit

/// Soft HT SoftVetWrapRollMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetWrapRollMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIGBlooms(on: root)
        addCIGStems(on: root)
        addCIGLeaves(on: root)
        addCIGBees(on: root)
        addCIGDew(on: root)
        addCIGGrass(on: root)
        addCIGButterfly(on: root)
        addCIGStone(on: root)
        addCIGSoil(on: root)
        addCIGCloth(on: root)
        addCIGBase(on: root)
        addCIGShadow(on: root)
        polishSoftVetWrapRollMossCrestMaterials(on: root)
    }

    private static func addCIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetWrapRollMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIGStems(on root: SCNNode) {
        if root.childNode(withName: "htCIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetWrapRollMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetWrapRollMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIGBees(on root: SCNNode) {
        if root.childNode(withName: "htCIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetWrapRollMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIGDew(on root: SCNNode) {
        if root.childNode(withName: "htCIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetWrapRollMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetWrapRollMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetWrapRollMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIGStone(on root: SCNNode) {
        if root.childNode(withName: "htCIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetWrapRollMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapRollMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapRollMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIGBase(on root: SCNNode) {
        if root.childNode(withName: "htCIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapRollMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softVetWrapRollMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetWrapRollMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
