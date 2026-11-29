import SceneKit
import UIKit

/// Soft HT SoftTieDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILYBlooms(on: root)
        addILYStems(on: root)
        addILYLeaves(on: root)
        addILYBees(on: root)
        addILYDew(on: root)
        addILYGrass(on: root)
        addILYButterfly(on: root)
        addILYStone(on: root)
        addILYSoil(on: root)
        addILYCloth(on: root)
        addILYBase(on: root)
        addILYShadow(on: root)
        polishSoftTieDryBarnMossCrestMaterials(on: root)
    }

    private static func addILYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILYStems(on root: SCNNode) {
        if root.childNode(withName: "htILYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILYBees(on root: SCNNode) {
        if root.childNode(withName: "htILYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILYDew(on root: SCNNode) {
        if root.childNode(withName: "htILYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILYGrass(on root: SCNNode) {
        if root.childNode(withName: "htILYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILYStone(on root: SCNNode) {
        if root.childNode(withName: "htILYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILYSoil(on root: SCNNode) {
        if root.childNode(withName: "htILYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILYCloth(on root: SCNNode) {
        if root.childNode(withName: "htILYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILYBase(on root: SCNNode) {
        if root.childNode(withName: "htILYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILYShadow(on root: SCNNode) {
        if root.childNode(withName: "htILYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTieDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
