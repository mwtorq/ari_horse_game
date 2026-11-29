import SceneKit
import UIKit

/// Soft HT SoftShieldPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPGBlooms(on: root)
        addJPGStems(on: root)
        addJPGLeaves(on: root)
        addJPGBees(on: root)
        addJPGDew(on: root)
        addJPGGrass(on: root)
        addJPGButterfly(on: root)
        addJPGStone(on: root)
        addJPGSoil(on: root)
        addJPGCloth(on: root)
        addJPGBase(on: root)
        addJPGShadow(on: root)
        polishSoftShieldPegBarnMossCrestMaterials(on: root)
    }

    private static func addJPGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPGStems(on root: SCNNode) {
        if root.childNode(withName: "htJPGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPGBees(on root: SCNNode) {
        if root.childNode(withName: "htJPGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPGDew(on root: SCNNode) {
        if root.childNode(withName: "htJPGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPGGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPGStone(on root: SCNNode) {
        if root.childNode(withName: "htJPGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPGSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPGCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPGBase(on root: SCNNode) {
        if root.childNode(withName: "htJPGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPGShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShieldPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
