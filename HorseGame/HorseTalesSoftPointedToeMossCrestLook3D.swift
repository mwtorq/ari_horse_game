import SceneKit
import UIKit

/// Soft HT SoftPointedToeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPointedToeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGNBlooms(on: root)
        addCGNStems(on: root)
        addCGNLeaves(on: root)
        addCGNBees(on: root)
        addCGNDew(on: root)
        addCGNGrass(on: root)
        addCGNButterfly(on: root)
        addCGNStone(on: root)
        addCGNSoil(on: root)
        addCGNCloth(on: root)
        addCGNBase(on: root)
        addCGNShadow(on: root)
        polishSoftPointedToeMossCrestMaterials(on: root)
    }

    private static func addCGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPointedToeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGNStems(on root: SCNNode) {
        if root.childNode(withName: "htCGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPointedToeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPointedToeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGNBees(on root: SCNNode) {
        if root.childNode(withName: "htCGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPointedToeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGNDew(on root: SCNNode) {
        if root.childNode(withName: "htCGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPointedToeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPointedToeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPointedToeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGNStone(on root: SCNNode) {
        if root.childNode(withName: "htCGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPointedToeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPointedToeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPointedToeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGNBase(on root: SCNNode) {
        if root.childNode(withName: "htCGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPointedToeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPointedToeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPointedToeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
