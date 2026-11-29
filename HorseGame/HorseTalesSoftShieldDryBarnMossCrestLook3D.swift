import SceneKit
import UIKit

/// Soft HT SoftShieldDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPLBlooms(on: root)
        addJPLStems(on: root)
        addJPLLeaves(on: root)
        addJPLBees(on: root)
        addJPLDew(on: root)
        addJPLGrass(on: root)
        addJPLButterfly(on: root)
        addJPLStone(on: root)
        addJPLSoil(on: root)
        addJPLCloth(on: root)
        addJPLBase(on: root)
        addJPLShadow(on: root)
        polishSoftShieldDryBarnMossCrestMaterials(on: root)
    }

    private static func addJPLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPLStems(on root: SCNNode) {
        if root.childNode(withName: "htJPLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPLBees(on root: SCNNode) {
        if root.childNode(withName: "htJPLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPLDew(on root: SCNNode) {
        if root.childNode(withName: "htJPLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPLGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPLStone(on root: SCNNode) {
        if root.childNode(withName: "htJPLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPLSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPLCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPLBase(on root: SCNNode) {
        if root.childNode(withName: "htJPLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPLShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
