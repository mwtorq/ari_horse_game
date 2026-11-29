import SceneKit
import UIKit

/// Soft HT SoftBeanArborMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeanArborMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOPBlooms(on: root)
        addAOPStems(on: root)
        addAOPLeaves(on: root)
        addAOPBees(on: root)
        addAOPDew(on: root)
        addAOPGrass(on: root)
        addAOPButterfly(on: root)
        addAOPStone(on: root)
        addAOPSoil(on: root)
        addAOPCloth(on: root)
        addAOPBase(on: root)
        addAOPShadow(on: root)
        polishSoftBeanArborMossCrestMaterials(on: root)
    }

    private static func addAOPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeanArborMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOPStems(on root: SCNNode) {
        if root.childNode(withName: "htAOPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeanArborMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeanArborMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOPBees(on root: SCNNode) {
        if root.childNode(withName: "htAOPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeanArborMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOPDew(on root: SCNNode) {
        if root.childNode(withName: "htAOPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeanArborMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeanArborMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeanArborMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOPStone(on root: SCNNode) {
        if root.childNode(withName: "htAOPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeanArborMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAOPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanArborMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAOPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanArborMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOPBase(on root: SCNNode) {
        if root.childNode(withName: "htAOPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanArborMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeanArborMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeanArborMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
