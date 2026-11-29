import SceneKit
import UIKit

/// Soft HT SoftClementineRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClementineRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addALXBlooms(on: root)
        addALXStems(on: root)
        addALXLeaves(on: root)
        addALXBees(on: root)
        addALXDew(on: root)
        addALXGrass(on: root)
        addALXButterfly(on: root)
        addALXStone(on: root)
        addALXSoil(on: root)
        addALXCloth(on: root)
        addALXBase(on: root)
        addALXShadow(on: root)
        polishSoftClementineRowMossCrestMaterials(on: root)
    }

    private static func addALXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htALXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softClementineRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALXStems(on root: SCNNode) {
        if root.childNode(withName: "htALXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softClementineRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htALXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softClementineRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addALXBees(on root: SCNNode) {
        if root.childNode(withName: "htALXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softClementineRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALXDew(on root: SCNNode) {
        if root.childNode(withName: "htALXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softClementineRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addALXGrass(on root: SCNNode) {
        if root.childNode(withName: "htALXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softClementineRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addALXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htALXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softClementineRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addALXStone(on root: SCNNode) {
        if root.childNode(withName: "htALXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softClementineRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addALXSoil(on root: SCNNode) {
        if root.childNode(withName: "htALXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClementineRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALXCloth(on root: SCNNode) {
        if root.childNode(withName: "htALXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClementineRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALXBase(on root: SCNNode) {
        if root.childNode(withName: "htALXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClementineRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addALXShadow(on root: SCNNode) {
        if root.childNode(withName: "htALXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htALXShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softClementineRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClementineRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
