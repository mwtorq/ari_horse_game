import SceneKit
import UIKit

/// Soft HT SoftSaddlePadBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddlePadBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPOBlooms(on: root)
        addHPOStems(on: root)
        addHPOLeaves(on: root)
        addHPOBees(on: root)
        addHPODew(on: root)
        addHPOGrass(on: root)
        addHPOButterfly(on: root)
        addHPOStone(on: root)
        addHPOSoil(on: root)
        addHPOCloth(on: root)
        addHPOBase(on: root)
        addHPOShadow(on: root)
        polishSoftSaddlePadBarnMossCrestMaterials(on: root)
    }

    private static func addHPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddlePadBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPOStems(on root: SCNNode) {
        if root.childNode(withName: "htHPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddlePadBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddlePadBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPOBees(on root: SCNNode) {
        if root.childNode(withName: "htHPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddlePadBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPODew(on root: SCNNode) {
        if root.childNode(withName: "htHPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddlePadBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddlePadBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddlePadBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPOStone(on root: SCNNode) {
        if root.childNode(withName: "htHPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddlePadBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddlePadBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddlePadBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPOBase(on root: SCNNode) {
        if root.childNode(withName: "htHPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddlePadBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSaddlePadBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddlePadBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
