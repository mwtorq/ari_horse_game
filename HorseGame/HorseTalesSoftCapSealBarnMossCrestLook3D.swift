import SceneKit
import UIKit

/// Soft HT SoftCapSealBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapSealBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWYBlooms(on: root)
        addJWYStems(on: root)
        addJWYLeaves(on: root)
        addJWYBees(on: root)
        addJWYDew(on: root)
        addJWYGrass(on: root)
        addJWYButterfly(on: root)
        addJWYStone(on: root)
        addJWYSoil(on: root)
        addJWYCloth(on: root)
        addJWYBase(on: root)
        addJWYShadow(on: root)
        polishSoftCapSealBarnMossCrestMaterials(on: root)
    }

    private static func addJWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapSealBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWYStems(on root: SCNNode) {
        if root.childNode(withName: "htJWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapSealBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapSealBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWYBees(on root: SCNNode) {
        if root.childNode(withName: "htJWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapSealBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWYDew(on root: SCNNode) {
        if root.childNode(withName: "htJWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapSealBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapSealBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapSealBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWYStone(on root: SCNNode) {
        if root.childNode(withName: "htJWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapSealBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapSealBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapSealBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWYBase(on root: SCNNode) {
        if root.childNode(withName: "htJWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapSealBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCapSealBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapSealBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
