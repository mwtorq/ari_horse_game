import SceneKit
import UIKit

/// Soft HT SoftEmblemBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTRBlooms(on: root)
        addJTRStems(on: root)
        addJTRLeaves(on: root)
        addJTRBees(on: root)
        addJTRDew(on: root)
        addJTRGrass(on: root)
        addJTRButterfly(on: root)
        addJTRStone(on: root)
        addJTRSoil(on: root)
        addJTRCloth(on: root)
        addJTRBase(on: root)
        addJTRShadow(on: root)
        polishSoftEmblemBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTRStems(on root: SCNNode) {
        if root.childNode(withName: "htJTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTRBees(on root: SCNNode) {
        if root.childNode(withName: "htJTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTRDew(on root: SCNNode) {
        if root.childNode(withName: "htJTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTRStone(on root: SCNNode) {
        if root.childNode(withName: "htJTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTRBase(on root: SCNNode) {
        if root.childNode(withName: "htJTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEmblemBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
