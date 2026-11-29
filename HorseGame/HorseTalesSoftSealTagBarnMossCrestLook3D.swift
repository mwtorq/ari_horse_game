import SceneKit
import UIKit

/// Soft HT SoftSealTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKEBlooms(on: root)
        addJKEStems(on: root)
        addJKELeaves(on: root)
        addJKEBees(on: root)
        addJKEDew(on: root)
        addJKEGrass(on: root)
        addJKEButterfly(on: root)
        addJKEStone(on: root)
        addJKESoil(on: root)
        addJKECloth(on: root)
        addJKEBase(on: root)
        addJKEShadow(on: root)
        polishSoftSealTagBarnMossCrestMaterials(on: root)
    }

    private static func addJKEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKEStems(on root: SCNNode) {
        if root.childNode(withName: "htJKEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKELeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKEBees(on root: SCNNode) {
        if root.childNode(withName: "htJKEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKEDew(on root: SCNNode) {
        if root.childNode(withName: "htJKEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKEGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKEStone(on root: SCNNode) {
        if root.childNode(withName: "htJKEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKESoil(on root: SCNNode) {
        if root.childNode(withName: "htJKESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKECloth(on root: SCNNode) {
        if root.childNode(withName: "htJKECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKEBase(on root: SCNNode) {
        if root.childNode(withName: "htJKEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKEShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softSealTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
