import SceneKit
import UIKit

/// Soft HT SoftSpringClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUNBlooms(on: root)
        addCUNStems(on: root)
        addCUNLeaves(on: root)
        addCUNBees(on: root)
        addCUNDew(on: root)
        addCUNGrass(on: root)
        addCUNButterfly(on: root)
        addCUNStone(on: root)
        addCUNSoil(on: root)
        addCUNCloth(on: root)
        addCUNBase(on: root)
        addCUNShadow(on: root)
        polishSoftSpringClampMossCrestMaterials(on: root)
    }

    private static func addCUNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUNStems(on root: SCNNode) {
        if root.childNode(withName: "htCUNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUNBees(on root: SCNNode) {
        if root.childNode(withName: "htCUNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUNDew(on root: SCNNode) {
        if root.childNode(withName: "htCUNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUNStone(on root: SCNNode) {
        if root.childNode(withName: "htCUNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUNBase(on root: SCNNode) {
        if root.childNode(withName: "htCUNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUNShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpringClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
