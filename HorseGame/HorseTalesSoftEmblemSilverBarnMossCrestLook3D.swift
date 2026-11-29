import SceneKit
import UIKit

/// Soft HT SoftEmblemSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTPBlooms(on: root)
        addJTPStems(on: root)
        addJTPLeaves(on: root)
        addJTPBees(on: root)
        addJTPDew(on: root)
        addJTPGrass(on: root)
        addJTPButterfly(on: root)
        addJTPStone(on: root)
        addJTPSoil(on: root)
        addJTPCloth(on: root)
        addJTPBase(on: root)
        addJTPShadow(on: root)
        polishSoftEmblemSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTPStems(on root: SCNNode) {
        if root.childNode(withName: "htJTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTPBees(on root: SCNNode) {
        if root.childNode(withName: "htJTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTPDew(on root: SCNNode) {
        if root.childNode(withName: "htJTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTPStone(on root: SCNNode) {
        if root.childNode(withName: "htJTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTPBase(on root: SCNNode) {
        if root.childNode(withName: "htJTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEmblemSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
