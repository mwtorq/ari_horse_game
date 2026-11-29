import SceneKit
import UIKit

/// Soft HT SoftStapleGunBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStapleGunBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDSBlooms(on: root)
        addGDSStems(on: root)
        addGDSLeaves(on: root)
        addGDSBees(on: root)
        addGDSDew(on: root)
        addGDSGrass(on: root)
        addGDSButterfly(on: root)
        addGDSStone(on: root)
        addGDSSoil(on: root)
        addGDSCloth(on: root)
        addGDSBase(on: root)
        addGDSShadow(on: root)
        polishSoftStapleGunBarnMossCrestMaterials(on: root)
    }

    private static func addGDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStapleGunBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDSStems(on root: SCNNode) {
        if root.childNode(withName: "htGDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStapleGunBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStapleGunBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDSBees(on root: SCNNode) {
        if root.childNode(withName: "htGDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStapleGunBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDSDew(on root: SCNNode) {
        if root.childNode(withName: "htGDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStapleGunBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStapleGunBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStapleGunBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDSStone(on root: SCNNode) {
        if root.childNode(withName: "htGDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStapleGunBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDSBase(on root: SCNNode) {
        if root.childNode(withName: "htGDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStapleGunBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStapleGunBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
