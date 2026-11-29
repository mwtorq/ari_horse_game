import SceneKit
import UIKit

/// Soft HT SoftShieldEmblemMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldEmblemMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPOBlooms(on: root)
        addJPOStems(on: root)
        addJPOLeaves(on: root)
        addJPOBees(on: root)
        addJPODew(on: root)
        addJPOGrass(on: root)
        addJPOButterfly(on: root)
        addJPOStone(on: root)
        addJPOSoil(on: root)
        addJPOCloth(on: root)
        addJPOBase(on: root)
        addJPOShadow(on: root)
        polishSoftShieldEmblemMossCrestMaterials(on: root)
    }

    private static func addJPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldEmblemMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPOStems(on root: SCNNode) {
        if root.childNode(withName: "htJPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldEmblemMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldEmblemMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPOBees(on root: SCNNode) {
        if root.childNode(withName: "htJPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldEmblemMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPODew(on root: SCNNode) {
        if root.childNode(withName: "htJPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldEmblemMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldEmblemMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldEmblemMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPOStone(on root: SCNNode) {
        if root.childNode(withName: "htJPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldEmblemMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldEmblemMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldEmblemMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPOBase(on root: SCNNode) {
        if root.childNode(withName: "htJPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldEmblemMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softShieldEmblemMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldEmblemMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
