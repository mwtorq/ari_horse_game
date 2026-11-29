import SceneKit
import UIKit

/// Soft HT SoftNeedlePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedlePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCUBlooms(on: root)
        addKCUStems(on: root)
        addKCULeaves(on: root)
        addKCUBees(on: root)
        addKCUDew(on: root)
        addKCUGrass(on: root)
        addKCUButterfly(on: root)
        addKCUStone(on: root)
        addKCUSoil(on: root)
        addKCUCloth(on: root)
        addKCUBase(on: root)
        addKCUShadow(on: root)
        polishSoftNeedlePegBarnMossCrestMaterials(on: root)
    }

    private static func addKCUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedlePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCUStems(on root: SCNNode) {
        if root.childNode(withName: "htKCUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedlePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCULeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedlePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCUBees(on root: SCNNode) {
        if root.childNode(withName: "htKCUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedlePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCUDew(on root: SCNNode) {
        if root.childNode(withName: "htKCUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedlePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCUGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedlePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedlePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCUStone(on root: SCNNode) {
        if root.childNode(withName: "htKCUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedlePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCUSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedlePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCUCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedlePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCUBase(on root: SCNNode) {
        if root.childNode(withName: "htKCUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedlePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCUShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softNeedlePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedlePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
