import SceneKit
import UIKit

/// Soft HT SoftSaddleStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPPBlooms(on: root)
        addHPPStems(on: root)
        addHPPLeaves(on: root)
        addHPPBees(on: root)
        addHPPDew(on: root)
        addHPPGrass(on: root)
        addHPPButterfly(on: root)
        addHPPStone(on: root)
        addHPPSoil(on: root)
        addHPPCloth(on: root)
        addHPPBase(on: root)
        addHPPShadow(on: root)
        polishSoftSaddleStandBarnMossCrestMaterials(on: root)
    }

    private static func addHPPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPPStems(on root: SCNNode) {
        if root.childNode(withName: "htHPPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPPBees(on root: SCNNode) {
        if root.childNode(withName: "htHPPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPPDew(on root: SCNNode) {
        if root.childNode(withName: "htHPPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPPStone(on root: SCNNode) {
        if root.childNode(withName: "htHPPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPPBase(on root: SCNNode) {
        if root.childNode(withName: "htHPPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softSaddleStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
