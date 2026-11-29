import SceneKit
import UIKit

/// Soft HT SoftTreadmillBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreadmillBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGIIBlooms(on: root)
        addGIIStems(on: root)
        addGIILeaves(on: root)
        addGIIBees(on: root)
        addGIIDew(on: root)
        addGIIGrass(on: root)
        addGIIButterfly(on: root)
        addGIIStone(on: root)
        addGIISoil(on: root)
        addGIICloth(on: root)
        addGIIBase(on: root)
        addGIIShadow(on: root)
        polishSoftTreadmillBarnMossCrestMaterials(on: root)
    }

    private static func addGIIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGIIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreadmillBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIIStems(on root: SCNNode) {
        if root.childNode(withName: "htGIIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreadmillBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIILeaves(on root: SCNNode) {
        if root.childNode(withName: "htGIILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreadmillBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGIIBees(on root: SCNNode) {
        if root.childNode(withName: "htGIIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreadmillBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIIDew(on root: SCNNode) {
        if root.childNode(withName: "htGIIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreadmillBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGIIGrass(on root: SCNNode) {
        if root.childNode(withName: "htGIIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreadmillBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGIIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGIIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreadmillBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGIIStone(on root: SCNNode) {
        if root.childNode(withName: "htGIIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreadmillBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGIISoil(on root: SCNNode) {
        if root.childNode(withName: "htGIISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreadmillBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIICloth(on root: SCNNode) {
        if root.childNode(withName: "htGIICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreadmillBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIIBase(on root: SCNNode) {
        if root.childNode(withName: "htGIIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreadmillBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGIIShadow(on root: SCNNode) {
        if root.childNode(withName: "htGIIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGIIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTreadmillBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreadmillBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
