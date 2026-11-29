import SceneKit
import UIKit

/// Soft HT SoftUndercoatGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUndercoatGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOIBlooms(on: root)
        addEOIStems(on: root)
        addEOILeaves(on: root)
        addEOIBees(on: root)
        addEOIDew(on: root)
        addEOIGrass(on: root)
        addEOIButterfly(on: root)
        addEOIStone(on: root)
        addEOISoil(on: root)
        addEOICloth(on: root)
        addEOIBase(on: root)
        addEOIShadow(on: root)
        polishSoftUndercoatGunMossCrestMaterials(on: root)
    }

    private static func addEOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softUndercoatGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOIStems(on root: SCNNode) {
        if root.childNode(withName: "htEOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softUndercoatGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softUndercoatGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOIBees(on root: SCNNode) {
        if root.childNode(withName: "htEOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softUndercoatGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOIDew(on root: SCNNode) {
        if root.childNode(withName: "htEOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softUndercoatGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softUndercoatGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softUndercoatGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOIStone(on root: SCNNode) {
        if root.childNode(withName: "htEOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softUndercoatGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOISoil(on root: SCNNode) {
        if root.childNode(withName: "htEOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUndercoatGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOICloth(on root: SCNNode) {
        if root.childNode(withName: "htEOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUndercoatGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOIBase(on root: SCNNode) {
        if root.childNode(withName: "htEOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUndercoatGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softUndercoatGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUndercoatGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
