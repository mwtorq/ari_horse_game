import SceneKit
import UIKit

/// Soft HT SoftEyeDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFLBlooms(on: root)
        addKFLStems(on: root)
        addKFLLeaves(on: root)
        addKFLBees(on: root)
        addKFLDew(on: root)
        addKFLGrass(on: root)
        addKFLButterfly(on: root)
        addKFLStone(on: root)
        addKFLSoil(on: root)
        addKFLCloth(on: root)
        addKFLBase(on: root)
        addKFLShadow(on: root)
        polishSoftEyeDryBarnMossCrestMaterials(on: root)
    }

    private static func addKFLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFLStems(on root: SCNNode) {
        if root.childNode(withName: "htKFLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFLBees(on root: SCNNode) {
        if root.childNode(withName: "htKFLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFLDew(on root: SCNNode) {
        if root.childNode(withName: "htKFLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFLStone(on root: SCNNode) {
        if root.childNode(withName: "htKFLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFLBase(on root: SCNNode) {
        if root.childNode(withName: "htKFLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFLShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
