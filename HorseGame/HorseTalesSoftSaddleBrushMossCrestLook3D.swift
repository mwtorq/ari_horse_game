import SceneKit
import UIKit

/// Soft HT SoftSaddleBrushMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleBrushMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPUBlooms(on: root)
        addHPUStems(on: root)
        addHPULeaves(on: root)
        addHPUBees(on: root)
        addHPUDew(on: root)
        addHPUGrass(on: root)
        addHPUButterfly(on: root)
        addHPUStone(on: root)
        addHPUSoil(on: root)
        addHPUCloth(on: root)
        addHPUBase(on: root)
        addHPUShadow(on: root)
        polishSoftSaddleBrushMossCrestMaterials(on: root)
    }

    private static func addHPUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleBrushMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPUStems(on root: SCNNode) {
        if root.childNode(withName: "htHPUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleBrushMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPULeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleBrushMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPUBees(on root: SCNNode) {
        if root.childNode(withName: "htHPUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleBrushMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPUDew(on root: SCNNode) {
        if root.childNode(withName: "htHPUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleBrushMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleBrushMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleBrushMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPUStone(on root: SCNNode) {
        if root.childNode(withName: "htHPUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleBrushMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleBrushMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleBrushMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPUBase(on root: SCNNode) {
        if root.childNode(withName: "htHPUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleBrushMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPUShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSaddleBrushMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleBrushMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
