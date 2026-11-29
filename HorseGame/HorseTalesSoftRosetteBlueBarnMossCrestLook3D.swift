import SceneKit
import UIKit

/// Soft HT SoftRosetteBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIRGBlooms(on: root)
        addIRGStems(on: root)
        addIRGLeaves(on: root)
        addIRGBees(on: root)
        addIRGDew(on: root)
        addIRGGrass(on: root)
        addIRGButterfly(on: root)
        addIRGStone(on: root)
        addIRGSoil(on: root)
        addIRGCloth(on: root)
        addIRGBase(on: root)
        addIRGShadow(on: root)
        polishSoftRosetteBlueBarnMossCrestMaterials(on: root)
    }

    private static func addIRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRGStems(on root: SCNNode) {
        if root.childNode(withName: "htIRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIRGBees(on root: SCNNode) {
        if root.childNode(withName: "htIRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRGDew(on root: SCNNode) {
        if root.childNode(withName: "htIRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htIRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRGStone(on root: SCNNode) {
        if root.childNode(withName: "htIRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htIRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htIRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRGBase(on root: SCNNode) {
        if root.childNode(withName: "htIRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htIRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRosetteBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
