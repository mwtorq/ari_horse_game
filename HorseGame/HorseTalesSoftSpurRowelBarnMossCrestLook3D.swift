import SceneKit
import UIKit

/// Soft HT SoftSpurRowelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurRowelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIBGBlooms(on: root)
        addIBGStems(on: root)
        addIBGLeaves(on: root)
        addIBGBees(on: root)
        addIBGDew(on: root)
        addIBGGrass(on: root)
        addIBGButterfly(on: root)
        addIBGStone(on: root)
        addIBGSoil(on: root)
        addIBGCloth(on: root)
        addIBGBase(on: root)
        addIBGShadow(on: root)
        polishSoftSpurRowelBarnMossCrestMaterials(on: root)
    }

    private static func addIBGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIBGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurRowelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBGStems(on root: SCNNode) {
        if root.childNode(withName: "htIBGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurRowelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIBGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurRowelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIBGBees(on root: SCNNode) {
        if root.childNode(withName: "htIBGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurRowelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBGDew(on root: SCNNode) {
        if root.childNode(withName: "htIBGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurRowelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIBGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIBGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurRowelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIBGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIBGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurRowelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIBGStone(on root: SCNNode) {
        if root.childNode(withName: "htIBGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurRowelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIBGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIBGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRowelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIBGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRowelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBGBase(on root: SCNNode) {
        if root.childNode(withName: "htIBGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRowelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIBGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIBGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIBGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpurRowelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurRowelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
