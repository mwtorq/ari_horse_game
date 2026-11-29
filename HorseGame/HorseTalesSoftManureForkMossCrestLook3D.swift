import SceneKit
import UIKit

/// Soft HT SoftManureForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftManureForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATRBlooms(on: root)
        addATRStems(on: root)
        addATRLeaves(on: root)
        addATRBees(on: root)
        addATRDew(on: root)
        addATRGrass(on: root)
        addATRButterfly(on: root)
        addATRStone(on: root)
        addATRSoil(on: root)
        addATRCloth(on: root)
        addATRBase(on: root)
        addATRShadow(on: root)
        polishSoftManureForkMossCrestMaterials(on: root)
    }

    private static func addATRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softManureForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATRStems(on root: SCNNode) {
        if root.childNode(withName: "htATRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softManureForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softManureForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATRBees(on root: SCNNode) {
        if root.childNode(withName: "htATRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softManureForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATRDew(on root: SCNNode) {
        if root.childNode(withName: "htATRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softManureForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATRGrass(on root: SCNNode) {
        if root.childNode(withName: "htATRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softManureForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softManureForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATRStone(on root: SCNNode) {
        if root.childNode(withName: "htATRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softManureForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATRSoil(on root: SCNNode) {
        if root.childNode(withName: "htATRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATRCloth(on root: SCNNode) {
        if root.childNode(withName: "htATRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATRBase(on root: SCNNode) {
        if root.childNode(withName: "htATRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATRShadow(on root: SCNNode) {
        if root.childNode(withName: "htATRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softManureForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftManureForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
