import SceneKit
import UIKit

/// Soft HT SoftStarAniseRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarAniseRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGNBlooms(on: root)
        addAGNStems(on: root)
        addAGNLeaves(on: root)
        addAGNBees(on: root)
        addAGNDew(on: root)
        addAGNGrass(on: root)
        addAGNButterfly(on: root)
        addAGNStone(on: root)
        addAGNSoil(on: root)
        addAGNCloth(on: root)
        addAGNBase(on: root)
        addAGNShadow(on: root)
        polishSoftStarAniseRowMossCrestMaterials(on: root)
    }

    private static func addAGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarAniseRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGNStems(on root: SCNNode) {
        if root.childNode(withName: "htAGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarAniseRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarAniseRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGNBees(on root: SCNNode) {
        if root.childNode(withName: "htAGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarAniseRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGNDew(on root: SCNNode) {
        if root.childNode(withName: "htAGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarAniseRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarAniseRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarAniseRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGNStone(on root: SCNNode) {
        if root.childNode(withName: "htAGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarAniseRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarAniseRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarAniseRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGNBase(on root: SCNNode) {
        if root.childNode(withName: "htAGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarAniseRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGNShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStarAniseRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarAniseRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
