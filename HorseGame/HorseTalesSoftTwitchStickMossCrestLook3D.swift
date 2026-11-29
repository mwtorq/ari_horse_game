import SceneKit
import UIKit

/// Soft HT SoftTwitchStickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwitchStickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAVRBlooms(on: root)
        addAVRStems(on: root)
        addAVRLeaves(on: root)
        addAVRBees(on: root)
        addAVRDew(on: root)
        addAVRGrass(on: root)
        addAVRButterfly(on: root)
        addAVRStone(on: root)
        addAVRSoil(on: root)
        addAVRCloth(on: root)
        addAVRBase(on: root)
        addAVRShadow(on: root)
        polishSoftTwitchStickMossCrestMaterials(on: root)
    }

    private static func addAVRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAVRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwitchStickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVRStems(on root: SCNNode) {
        if root.childNode(withName: "htAVRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwitchStickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAVRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwitchStickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAVRBees(on root: SCNNode) {
        if root.childNode(withName: "htAVRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwitchStickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVRDew(on root: SCNNode) {
        if root.childNode(withName: "htAVRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwitchStickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAVRGrass(on root: SCNNode) {
        if root.childNode(withName: "htAVRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwitchStickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAVRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAVRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwitchStickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAVRStone(on root: SCNNode) {
        if root.childNode(withName: "htAVRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwitchStickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAVRSoil(on root: SCNNode) {
        if root.childNode(withName: "htAVRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwitchStickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVRCloth(on root: SCNNode) {
        if root.childNode(withName: "htAVRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwitchStickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVRBase(on root: SCNNode) {
        if root.childNode(withName: "htAVRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwitchStickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAVRShadow(on root: SCNNode) {
        if root.childNode(withName: "htAVRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAVRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTwitchStickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwitchStickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
