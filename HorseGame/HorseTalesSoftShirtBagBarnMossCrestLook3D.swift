import SceneKit
import UIKit

/// Soft HT SoftShirtBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKGBlooms(on: root)
        addIKGStems(on: root)
        addIKGLeaves(on: root)
        addIKGBees(on: root)
        addIKGDew(on: root)
        addIKGGrass(on: root)
        addIKGButterfly(on: root)
        addIKGStone(on: root)
        addIKGSoil(on: root)
        addIKGCloth(on: root)
        addIKGBase(on: root)
        addIKGShadow(on: root)
        polishSoftShirtBagBarnMossCrestMaterials(on: root)
    }

    private static func addIKGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKGStems(on root: SCNNode) {
        if root.childNode(withName: "htIKGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKGBees(on root: SCNNode) {
        if root.childNode(withName: "htIKGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKGDew(on root: SCNNode) {
        if root.childNode(withName: "htIKGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKGStone(on root: SCNNode) {
        if root.childNode(withName: "htIKGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKGBase(on root: SCNNode) {
        if root.childNode(withName: "htIKGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softShirtBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
