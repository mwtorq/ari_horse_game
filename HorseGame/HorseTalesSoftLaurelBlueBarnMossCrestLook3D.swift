import SceneKit
import UIKit

/// Soft HT SoftLaurelBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDRBlooms(on: root)
        addJDRStems(on: root)
        addJDRLeaves(on: root)
        addJDRBees(on: root)
        addJDRDew(on: root)
        addJDRGrass(on: root)
        addJDRButterfly(on: root)
        addJDRStone(on: root)
        addJDRSoil(on: root)
        addJDRCloth(on: root)
        addJDRBase(on: root)
        addJDRShadow(on: root)
        polishSoftLaurelBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJDRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDRStems(on root: SCNNode) {
        if root.childNode(withName: "htJDRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDRBees(on root: SCNNode) {
        if root.childNode(withName: "htJDRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDRDew(on root: SCNNode) {
        if root.childNode(withName: "htJDRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDRGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDRStone(on root: SCNNode) {
        if root.childNode(withName: "htJDRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDRSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDRCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDRBase(on root: SCNNode) {
        if root.childNode(withName: "htJDRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDRShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softLaurelBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
