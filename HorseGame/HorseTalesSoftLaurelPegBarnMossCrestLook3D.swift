import SceneKit
import UIKit

/// Soft HT SoftLaurelPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEEBlooms(on: root)
        addJEEStems(on: root)
        addJEELeaves(on: root)
        addJEEBees(on: root)
        addJEEDew(on: root)
        addJEEGrass(on: root)
        addJEEButterfly(on: root)
        addJEEStone(on: root)
        addJEESoil(on: root)
        addJEECloth(on: root)
        addJEEBase(on: root)
        addJEEShadow(on: root)
        polishSoftLaurelPegBarnMossCrestMaterials(on: root)
    }

    private static func addJEEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEEStems(on root: SCNNode) {
        if root.childNode(withName: "htJEEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEEBees(on root: SCNNode) {
        if root.childNode(withName: "htJEEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEEDew(on root: SCNNode) {
        if root.childNode(withName: "htJEEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEEStone(on root: SCNNode) {
        if root.childNode(withName: "htJEEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEESoil(on root: SCNNode) {
        if root.childNode(withName: "htJEESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEECloth(on root: SCNNode) {
        if root.childNode(withName: "htJEECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEEBase(on root: SCNNode) {
        if root.childNode(withName: "htJEEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLaurelPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
