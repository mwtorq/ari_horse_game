import SceneKit
import UIKit

/// Soft HT SoftXRayThyroidCollarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftXRayThyroidCollarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGRBlooms(on: root)
        addGGRStems(on: root)
        addGGRLeaves(on: root)
        addGGRBees(on: root)
        addGGRDew(on: root)
        addGGRGrass(on: root)
        addGGRButterfly(on: root)
        addGGRStone(on: root)
        addGGRSoil(on: root)
        addGGRCloth(on: root)
        addGGRBase(on: root)
        addGGRShadow(on: root)
        polishSoftXRayThyroidCollarMossCrestMaterials(on: root)
    }

    private static func addGGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softXRayThyroidCollarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGRStems(on root: SCNNode) {
        if root.childNode(withName: "htGGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softXRayThyroidCollarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softXRayThyroidCollarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGRBees(on root: SCNNode) {
        if root.childNode(withName: "htGGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softXRayThyroidCollarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGRDew(on root: SCNNode) {
        if root.childNode(withName: "htGGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softXRayThyroidCollarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softXRayThyroidCollarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softXRayThyroidCollarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGRStone(on root: SCNNode) {
        if root.childNode(withName: "htGGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softXRayThyroidCollarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXRayThyroidCollarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXRayThyroidCollarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGRBase(on root: SCNNode) {
        if root.childNode(withName: "htGGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXRayThyroidCollarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softXRayThyroidCollarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftXRayThyroidCollarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
