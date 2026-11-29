import SceneKit
import UIKit

/// Soft HT SoftSterilizerBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSterilizerBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLUBlooms(on: root)
        addCLUStems(on: root)
        addCLULeaves(on: root)
        addCLUBees(on: root)
        addCLUDew(on: root)
        addCLUGrass(on: root)
        addCLUButterfly(on: root)
        addCLUStone(on: root)
        addCLUSoil(on: root)
        addCLUCloth(on: root)
        addCLUBase(on: root)
        addCLUShadow(on: root)
        polishSoftSterilizerBagMossCrestMaterials(on: root)
    }

    private static func addCLUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSterilizerBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLUStems(on root: SCNNode) {
        if root.childNode(withName: "htCLUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSterilizerBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSterilizerBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLUBees(on root: SCNNode) {
        if root.childNode(withName: "htCLUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSterilizerBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLUDew(on root: SCNNode) {
        if root.childNode(withName: "htCLUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSterilizerBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSterilizerBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSterilizerBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLUStone(on root: SCNNode) {
        if root.childNode(withName: "htCLUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSterilizerBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLUBase(on root: SCNNode) {
        if root.childNode(withName: "htCLUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSterilizerBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSterilizerBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
