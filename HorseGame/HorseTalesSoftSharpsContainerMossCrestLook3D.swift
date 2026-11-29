import SceneKit
import UIKit

/// Soft HT SoftSharpsContainerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSharpsContainerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDIBlooms(on: root)
        addGDIStems(on: root)
        addGDILeaves(on: root)
        addGDIBees(on: root)
        addGDIDew(on: root)
        addGDIGrass(on: root)
        addGDIButterfly(on: root)
        addGDIStone(on: root)
        addGDISoil(on: root)
        addGDICloth(on: root)
        addGDIBase(on: root)
        addGDIShadow(on: root)
        polishSoftSharpsContainerMossCrestMaterials(on: root)
    }

    private static func addGDIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSharpsContainerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDIStems(on root: SCNNode) {
        if root.childNode(withName: "htGDIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSharpsContainerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSharpsContainerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDIBees(on root: SCNNode) {
        if root.childNode(withName: "htGDIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSharpsContainerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDIDew(on root: SCNNode) {
        if root.childNode(withName: "htGDIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSharpsContainerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSharpsContainerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSharpsContainerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDIStone(on root: SCNNode) {
        if root.childNode(withName: "htGDIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSharpsContainerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDISoil(on root: SCNNode) {
        if root.childNode(withName: "htGDISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSharpsContainerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDICloth(on root: SCNNode) {
        if root.childNode(withName: "htGDICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSharpsContainerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDIBase(on root: SCNNode) {
        if root.childNode(withName: "htGDIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSharpsContainerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSharpsContainerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSharpsContainerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
