import SceneKit
import UIKit

/// Soft HT SoftOvercheckBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvercheckBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKIBlooms(on: root)
        addGKIStems(on: root)
        addGKILeaves(on: root)
        addGKIBees(on: root)
        addGKIDew(on: root)
        addGKIGrass(on: root)
        addGKIButterfly(on: root)
        addGKIStone(on: root)
        addGKISoil(on: root)
        addGKICloth(on: root)
        addGKIBase(on: root)
        addGKIShadow(on: root)
        polishSoftOvercheckBarnMossCrestMaterials(on: root)
    }

    private static func addGKIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvercheckBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKIStems(on root: SCNNode) {
        if root.childNode(withName: "htGKIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvercheckBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKILeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvercheckBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKIBees(on root: SCNNode) {
        if root.childNode(withName: "htGKIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvercheckBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKIDew(on root: SCNNode) {
        if root.childNode(withName: "htGKIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvercheckBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvercheckBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvercheckBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKIStone(on root: SCNNode) {
        if root.childNode(withName: "htGKIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvercheckBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKISoil(on root: SCNNode) {
        if root.childNode(withName: "htGKISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKISoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKICloth(on root: SCNNode) {
        if root.childNode(withName: "htGKICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKICloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKIBase(on root: SCNNode) {
        if root.childNode(withName: "htGKIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKIShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvercheckBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvercheckBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
