import SceneKit
import UIKit

/// Soft HT SoftShieldFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPEBlooms(on: root)
        addJPEStems(on: root)
        addJPELeaves(on: root)
        addJPEBees(on: root)
        addJPEDew(on: root)
        addJPEGrass(on: root)
        addJPEButterfly(on: root)
        addJPEStone(on: root)
        addJPESoil(on: root)
        addJPECloth(on: root)
        addJPEBase(on: root)
        addJPEShadow(on: root)
        polishSoftShieldFitBarnMossCrestMaterials(on: root)
    }

    private static func addJPEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPEStems(on root: SCNNode) {
        if root.childNode(withName: "htJPEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPELeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPEBees(on root: SCNNode) {
        if root.childNode(withName: "htJPEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPEDew(on root: SCNNode) {
        if root.childNode(withName: "htJPEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPEStone(on root: SCNNode) {
        if root.childNode(withName: "htJPEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPESoil(on root: SCNNode) {
        if root.childNode(withName: "htJPESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPESoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPECloth(on root: SCNNode) {
        if root.childNode(withName: "htJPECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPECloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPEBase(on root: SCNNode) {
        if root.childNode(withName: "htJPEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPEShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
