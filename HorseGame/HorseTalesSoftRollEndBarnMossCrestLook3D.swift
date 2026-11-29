import SceneKit
import UIKit

/// Soft HT SoftRollEndBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollEndBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTGBlooms(on: root)
        addJTGStems(on: root)
        addJTGLeaves(on: root)
        addJTGBees(on: root)
        addJTGDew(on: root)
        addJTGGrass(on: root)
        addJTGButterfly(on: root)
        addJTGStone(on: root)
        addJTGSoil(on: root)
        addJTGCloth(on: root)
        addJTGBase(on: root)
        addJTGShadow(on: root)
        polishSoftRollEndBarnMossCrestMaterials(on: root)
    }

    private static func addJTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollEndBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTGStems(on root: SCNNode) {
        if root.childNode(withName: "htJTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollEndBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollEndBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTGBees(on root: SCNNode) {
        if root.childNode(withName: "htJTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollEndBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTGDew(on root: SCNNode) {
        if root.childNode(withName: "htJTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollEndBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollEndBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollEndBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTGStone(on root: SCNNode) {
        if root.childNode(withName: "htJTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollEndBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollEndBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollEndBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTGBase(on root: SCNNode) {
        if root.childNode(withName: "htJTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollEndBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRollEndBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollEndBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
