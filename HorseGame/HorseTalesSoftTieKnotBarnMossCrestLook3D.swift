import SceneKit
import UIKit

/// Soft HT SoftTieKnotBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieKnotBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILGBlooms(on: root)
        addILGStems(on: root)
        addILGLeaves(on: root)
        addILGBees(on: root)
        addILGDew(on: root)
        addILGGrass(on: root)
        addILGButterfly(on: root)
        addILGStone(on: root)
        addILGSoil(on: root)
        addILGCloth(on: root)
        addILGBase(on: root)
        addILGShadow(on: root)
        polishSoftTieKnotBarnMossCrestMaterials(on: root)
    }

    private static func addILGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieKnotBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILGStems(on root: SCNNode) {
        if root.childNode(withName: "htILGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieKnotBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieKnotBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILGBees(on root: SCNNode) {
        if root.childNode(withName: "htILGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieKnotBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILGDew(on root: SCNNode) {
        if root.childNode(withName: "htILGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieKnotBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILGGrass(on root: SCNNode) {
        if root.childNode(withName: "htILGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieKnotBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieKnotBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILGStone(on root: SCNNode) {
        if root.childNode(withName: "htILGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieKnotBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILGSoil(on root: SCNNode) {
        if root.childNode(withName: "htILGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieKnotBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILGCloth(on root: SCNNode) {
        if root.childNode(withName: "htILGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieKnotBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILGBase(on root: SCNNode) {
        if root.childNode(withName: "htILGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieKnotBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILGShadow(on root: SCNNode) {
        if root.childNode(withName: "htILGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTieKnotBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieKnotBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
