import SceneKit
import UIKit

/// Soft HT SoftWatermelonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWatermelonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJPBlooms(on: root)
        addAJPStems(on: root)
        addAJPLeaves(on: root)
        addAJPBees(on: root)
        addAJPDew(on: root)
        addAJPGrass(on: root)
        addAJPButterfly(on: root)
        addAJPStone(on: root)
        addAJPSoil(on: root)
        addAJPCloth(on: root)
        addAJPBase(on: root)
        addAJPShadow(on: root)
        polishSoftWatermelonRowMossCrestMaterials(on: root)
    }

    private static func addAJPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWatermelonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJPStems(on root: SCNNode) {
        if root.childNode(withName: "htAJPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWatermelonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWatermelonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJPBees(on root: SCNNode) {
        if root.childNode(withName: "htAJPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWatermelonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJPDew(on root: SCNNode) {
        if root.childNode(withName: "htAJPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWatermelonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJPGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWatermelonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWatermelonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJPStone(on root: SCNNode) {
        if root.childNode(withName: "htAJPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWatermelonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJPSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatermelonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJPCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatermelonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJPBase(on root: SCNNode) {
        if root.childNode(withName: "htAJPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatermelonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJPShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJPShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWatermelonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWatermelonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
