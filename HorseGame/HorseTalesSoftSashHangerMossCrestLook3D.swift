import SceneKit
import UIKit

/// Soft HT SoftSashHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addITGBlooms(on: root)
        addITGStems(on: root)
        addITGLeaves(on: root)
        addITGBees(on: root)
        addITGDew(on: root)
        addITGGrass(on: root)
        addITGButterfly(on: root)
        addITGStone(on: root)
        addITGSoil(on: root)
        addITGCloth(on: root)
        addITGBase(on: root)
        addITGShadow(on: root)
        polishSoftSashHangerMossCrestMaterials(on: root)
    }

    private static func addITGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htITGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITGStems(on root: SCNNode) {
        if root.childNode(withName: "htITGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htITGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addITGBees(on root: SCNNode) {
        if root.childNode(withName: "htITGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITGDew(on root: SCNNode) {
        if root.childNode(withName: "htITGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addITGGrass(on root: SCNNode) {
        if root.childNode(withName: "htITGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addITGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htITGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addITGStone(on root: SCNNode) {
        if root.childNode(withName: "htITGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addITGSoil(on root: SCNNode) {
        if root.childNode(withName: "htITGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITGCloth(on root: SCNNode) {
        if root.childNode(withName: "htITGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITGBase(on root: SCNNode) {
        if root.childNode(withName: "htITGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addITGShadow(on root: SCNNode) {
        if root.childNode(withName: "htITGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htITGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSashHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
