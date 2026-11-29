import SceneKit
import UIKit

/// Soft HT SoftSaddleOilBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleOilBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPRBlooms(on: root)
        addHPRStems(on: root)
        addHPRLeaves(on: root)
        addHPRBees(on: root)
        addHPRDew(on: root)
        addHPRGrass(on: root)
        addHPRButterfly(on: root)
        addHPRStone(on: root)
        addHPRSoil(on: root)
        addHPRCloth(on: root)
        addHPRBase(on: root)
        addHPRShadow(on: root)
        polishSoftSaddleOilBarnMossCrestMaterials(on: root)
    }

    private static func addHPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleOilBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPRStems(on root: SCNNode) {
        if root.childNode(withName: "htHPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleOilBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleOilBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPRBees(on root: SCNNode) {
        if root.childNode(withName: "htHPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleOilBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPRDew(on root: SCNNode) {
        if root.childNode(withName: "htHPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleOilBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleOilBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleOilBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPRStone(on root: SCNNode) {
        if root.childNode(withName: "htHPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleOilBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleOilBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleOilBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPRBase(on root: SCNNode) {
        if root.childNode(withName: "htHPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleOilBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSaddleOilBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleOilBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
