import SceneKit
import UIKit

/// Soft HT SoftEyeFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFRBlooms(on: root)
        addKFRStems(on: root)
        addKFRLeaves(on: root)
        addKFRBees(on: root)
        addKFRDew(on: root)
        addKFRGrass(on: root)
        addKFRButterfly(on: root)
        addKFRStone(on: root)
        addKFRSoil(on: root)
        addKFRCloth(on: root)
        addKFRBase(on: root)
        addKFRShadow(on: root)
        polishSoftEyeFrameBarnMossCrestMaterials(on: root)
    }

    private static func addKFRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFRStems(on root: SCNNode) {
        if root.childNode(withName: "htKFRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFRBees(on root: SCNNode) {
        if root.childNode(withName: "htKFRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFRDew(on root: SCNNode) {
        if root.childNode(withName: "htKFRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFRStone(on root: SCNNode) {
        if root.childNode(withName: "htKFRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFRBase(on root: SCNNode) {
        if root.childNode(withName: "htKFRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFRShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEyeFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
