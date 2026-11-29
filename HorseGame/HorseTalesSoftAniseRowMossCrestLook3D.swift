import SceneKit
import UIKit

/// Soft HT SoftAniseRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFXBlooms(on: root)
        addAFXStems(on: root)
        addAFXLeaves(on: root)
        addAFXBees(on: root)
        addAFXDew(on: root)
        addAFXGrass(on: root)
        addAFXButterfly(on: root)
        addAFXStone(on: root)
        addAFXSoil(on: root)
        addAFXCloth(on: root)
        addAFXBase(on: root)
        addAFXShadow(on: root)
        polishSoftAniseRowMossCrestMaterials(on: root)
    }

    private static func addAFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFXStems(on root: SCNNode) {
        if root.childNode(withName: "htAFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFXBees(on root: SCNNode) {
        if root.childNode(withName: "htAFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFXDew(on root: SCNNode) {
        if root.childNode(withName: "htAFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFXStone(on root: SCNNode) {
        if root.childNode(withName: "htAFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAniseRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAniseRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFXBase(on root: SCNNode) {
        if root.childNode(withName: "htAFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAniseRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAniseRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
