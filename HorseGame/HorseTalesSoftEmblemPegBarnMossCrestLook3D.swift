import SceneKit
import UIKit

/// Soft HT SoftEmblemPegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemPegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUEBlooms(on: root)
        addJUEStems(on: root)
        addJUELeaves(on: root)
        addJUEBees(on: root)
        addJUEDew(on: root)
        addJUEGrass(on: root)
        addJUEButterfly(on: root)
        addJUEStone(on: root)
        addJUESoil(on: root)
        addJUECloth(on: root)
        addJUEBase(on: root)
        addJUEShadow(on: root)
        polishSoftEmblemPegBarnMossCrestMaterials(on: root)
    }

    private static func addJUEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemPegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUEStems(on root: SCNNode) {
        if root.childNode(withName: "htJUEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemPegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemPegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUEBees(on root: SCNNode) {
        if root.childNode(withName: "htJUEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemPegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUEDew(on root: SCNNode) {
        if root.childNode(withName: "htJUEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemPegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemPegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemPegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUEStone(on root: SCNNode) {
        if root.childNode(withName: "htJUEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemPegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUESoil(on root: SCNNode) {
        if root.childNode(withName: "htJUESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemPegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUECloth(on root: SCNNode) {
        if root.childNode(withName: "htJUECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemPegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUEBase(on root: SCNNode) {
        if root.childNode(withName: "htJUEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemPegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softEmblemPegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemPegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
