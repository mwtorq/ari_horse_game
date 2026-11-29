import SceneKit
import UIKit

/// Soft HT SoftStrapBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNNBlooms(on: root)
        addKNNStems(on: root)
        addKNNLeaves(on: root)
        addKNNBees(on: root)
        addKNNDew(on: root)
        addKNNGrass(on: root)
        addKNNButterfly(on: root)
        addKNNStone(on: root)
        addKNNSoil(on: root)
        addKNNCloth(on: root)
        addKNNBase(on: root)
        addKNNShadow(on: root)
        polishSoftStrapBagBarnMossCrestMaterials(on: root)
    }

    private static func addKNNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNNStems(on root: SCNNode) {
        if root.childNode(withName: "htKNNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNNBees(on root: SCNNode) {
        if root.childNode(withName: "htKNNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNNDew(on root: SCNNode) {
        if root.childNode(withName: "htKNNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNNStone(on root: SCNNode) {
        if root.childNode(withName: "htKNNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNNBase(on root: SCNNode) {
        if root.childNode(withName: "htKNNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
