import SceneKit
import UIKit

/// Soft HT SoftSandAnchorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandAnchorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNUBlooms(on: root)
        addCNUStems(on: root)
        addCNULeaves(on: root)
        addCNUBees(on: root)
        addCNUDew(on: root)
        addCNUGrass(on: root)
        addCNUButterfly(on: root)
        addCNUStone(on: root)
        addCNUSoil(on: root)
        addCNUCloth(on: root)
        addCNUBase(on: root)
        addCNUShadow(on: root)
        polishSoftSandAnchorMossCrestMaterials(on: root)
    }

    private static func addCNUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandAnchorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNUStems(on root: SCNNode) {
        if root.childNode(withName: "htCNUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandAnchorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandAnchorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNUBees(on root: SCNNode) {
        if root.childNode(withName: "htCNUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandAnchorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNUDew(on root: SCNNode) {
        if root.childNode(withName: "htCNUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandAnchorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandAnchorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandAnchorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNUStone(on root: SCNNode) {
        if root.childNode(withName: "htCNUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandAnchorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCNUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandAnchorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCNUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandAnchorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNUBase(on root: SCNNode) {
        if root.childNode(withName: "htCNUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandAnchorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSandAnchorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandAnchorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
