import SceneKit
import UIKit

/// Soft HT SoftTubePinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubePinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSGBlooms(on: root)
        addJSGStems(on: root)
        addJSGLeaves(on: root)
        addJSGBees(on: root)
        addJSGDew(on: root)
        addJSGGrass(on: root)
        addJSGButterfly(on: root)
        addJSGStone(on: root)
        addJSGSoil(on: root)
        addJSGCloth(on: root)
        addJSGBase(on: root)
        addJSGShadow(on: root)
        polishSoftTubePinBarnMossCrestMaterials(on: root)
    }

    private static func addJSGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubePinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSGStems(on root: SCNNode) {
        if root.childNode(withName: "htJSGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubePinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubePinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSGBees(on root: SCNNode) {
        if root.childNode(withName: "htJSGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubePinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSGDew(on root: SCNNode) {
        if root.childNode(withName: "htJSGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubePinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubePinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubePinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSGStone(on root: SCNNode) {
        if root.childNode(withName: "htJSGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubePinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubePinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubePinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSGBase(on root: SCNNode) {
        if root.childNode(withName: "htJSGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubePinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTubePinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubePinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
