import SceneKit
import UIKit

/// Soft HT SoftStepBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStepBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEGRBlooms(on: root)
        addEGRStems(on: root)
        addEGRLeaves(on: root)
        addEGRBees(on: root)
        addEGRDew(on: root)
        addEGRGrass(on: root)
        addEGRButterfly(on: root)
        addEGRStone(on: root)
        addEGRSoil(on: root)
        addEGRCloth(on: root)
        addEGRBase(on: root)
        addEGRShadow(on: root)
        polishSoftStepBlockMossCrestMaterials(on: root)
    }

    private static func addEGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStepBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGRStems(on root: SCNNode) {
        if root.childNode(withName: "htEGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStepBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStepBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEGRBees(on root: SCNNode) {
        if root.childNode(withName: "htEGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStepBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGRDew(on root: SCNNode) {
        if root.childNode(withName: "htEGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStepBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStepBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStepBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEGRStone(on root: SCNNode) {
        if root.childNode(withName: "htEGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStepBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStepBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStepBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGRBase(on root: SCNNode) {
        if root.childNode(withName: "htEGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStepBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEGRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStepBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStepBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
