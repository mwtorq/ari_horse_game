import SceneKit
import UIKit

/// Soft HT SoftTubeRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRGBlooms(on: root)
        addJRGStems(on: root)
        addJRGLeaves(on: root)
        addJRGBees(on: root)
        addJRGDew(on: root)
        addJRGGrass(on: root)
        addJRGButterfly(on: root)
        addJRGStone(on: root)
        addJRGSoil(on: root)
        addJRGCloth(on: root)
        addJRGBase(on: root)
        addJRGShadow(on: root)
        polishSoftTubeRedBarnMossCrestMaterials(on: root)
    }

    private static func addJRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRGStems(on root: SCNNode) {
        if root.childNode(withName: "htJRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRGBees(on root: SCNNode) {
        if root.childNode(withName: "htJRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRGDew(on root: SCNNode) {
        if root.childNode(withName: "htJRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRGStone(on root: SCNNode) {
        if root.childNode(withName: "htJRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRGBase(on root: SCNNode) {
        if root.childNode(withName: "htJRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTubeRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
