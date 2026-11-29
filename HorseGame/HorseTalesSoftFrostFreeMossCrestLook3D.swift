import SceneKit
import UIKit

/// Soft HT SoftFrostFreeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFrostFreeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVIBlooms(on: root)
        addAVIStems(on: root)
        addAVILeaves(on: root)
        addAVIBees(on: root)
        addAVIDew(on: root)
        addAVIGrass(on: root)
        addAVIButterfly(on: root)
        addAVIStone(on: root)
        addAVISoil(on: root)
        addAVICloth(on: root)
        addAVIBase(on: root)
        addAVIShadow(on: root)
        polishSoftFrostFreeMossCrestMaterials(on: root)
    }

    private static func addAVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFrostFreeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVIStems(on root: SCNNode) {
        if root.childNode(withName: "htAVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFrostFreeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFrostFreeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVIBees(on root: SCNNode) {
        if root.childNode(withName: "htAVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFrostFreeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVIDew(on root: SCNNode) {
        if root.childNode(withName: "htAVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFrostFreeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFrostFreeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFrostFreeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVIStone(on root: SCNNode) {
        if root.childNode(withName: "htAVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFrostFreeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVISoil(on root: SCNNode) {
        if root.childNode(withName: "htAVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostFreeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVICloth(on root: SCNNode) {
        if root.childNode(withName: "htAVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostFreeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVIBase(on root: SCNNode) {
        if root.childNode(withName: "htAVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostFreeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFrostFreeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFrostFreeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
