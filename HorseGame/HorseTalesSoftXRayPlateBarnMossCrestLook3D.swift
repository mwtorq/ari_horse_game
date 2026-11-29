import SceneKit
import UIKit

/// Soft HT SoftXRayPlateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayPlateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGNBlooms(on: root)
        addGGNStems(on: root)
        addGGNLeaves(on: root)
        addGGNBees(on: root)
        addGGNDew(on: root)
        addGGNGrass(on: root)
        addGGNButterfly(on: root)
        addGGNStone(on: root)
        addGGNSoil(on: root)
        addGGNCloth(on: root)
        addGGNBase(on: root)
        addGGNShadow(on: root)
        polishSoftXRayPlateBarnMossCrestMaterials(on: root)
    }

    private static func addGGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayPlateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGNStems(on root: SCNNode) {
        if root.childNode(withName: "htGGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayPlateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayPlateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGNBees(on root: SCNNode) {
        if root.childNode(withName: "htGGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayPlateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGNDew(on root: SCNNode) {
        if root.childNode(withName: "htGGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayPlateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayPlateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayPlateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGNStone(on root: SCNNode) {
        if root.childNode(withName: "htGGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayPlateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXRayPlateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXRayPlateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGNBase(on root: SCNNode) {
        if root.childNode(withName: "htGGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXRayPlateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softXRayPlateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayPlateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
