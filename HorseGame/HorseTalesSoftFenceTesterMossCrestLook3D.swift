import SceneKit
import UIKit

/// Soft HT SoftFenceTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOGBlooms(on: root)
        addCOGStems(on: root)
        addCOGLeaves(on: root)
        addCOGBees(on: root)
        addCOGDew(on: root)
        addCOGGrass(on: root)
        addCOGButterfly(on: root)
        addCOGStone(on: root)
        addCOGSoil(on: root)
        addCOGCloth(on: root)
        addCOGBase(on: root)
        addCOGShadow(on: root)
        polishSoftFenceTesterMossCrestMaterials(on: root)
    }

    private static func addCOGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOGStems(on root: SCNNode) {
        if root.childNode(withName: "htCOGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOGBees(on root: SCNNode) {
        if root.childNode(withName: "htCOGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOGDew(on root: SCNNode) {
        if root.childNode(withName: "htCOGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOGGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOGStone(on root: SCNNode) {
        if root.childNode(withName: "htCOGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOGSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOGCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOGBase(on root: SCNNode) {
        if root.childNode(withName: "htCOGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOGShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOGShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
