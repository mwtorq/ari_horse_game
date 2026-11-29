import SceneKit
import UIKit

/// Soft HT SoftXRayGlovesBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayGlovesBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGQBlooms(on: root)
        addGGQStems(on: root)
        addGGQLeaves(on: root)
        addGGQBees(on: root)
        addGGQDew(on: root)
        addGGQGrass(on: root)
        addGGQButterfly(on: root)
        addGGQStone(on: root)
        addGGQSoil(on: root)
        addGGQCloth(on: root)
        addGGQBase(on: root)
        addGGQShadow(on: root)
        polishSoftXRayGlovesBarnMossCrestMaterials(on: root)
    }

    private static func addGGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayGlovesBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGQStems(on root: SCNNode) {
        if root.childNode(withName: "htGGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayGlovesBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayGlovesBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGQBees(on root: SCNNode) {
        if root.childNode(withName: "htGGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayGlovesBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGQDew(on root: SCNNode) {
        if root.childNode(withName: "htGGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayGlovesBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayGlovesBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayGlovesBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGQStone(on root: SCNNode) {
        if root.childNode(withName: "htGGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayGlovesBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softXRayGlovesBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softXRayGlovesBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGQBase(on root: SCNNode) {
        if root.childNode(withName: "htGGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softXRayGlovesBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softXRayGlovesBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayGlovesBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
