import SceneKit
import UIKit

/// Soft HT SoftNumberTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMRBlooms(on: root)
        addIMRStems(on: root)
        addIMRLeaves(on: root)
        addIMRBees(on: root)
        addIMRDew(on: root)
        addIMRGrass(on: root)
        addIMRButterfly(on: root)
        addIMRStone(on: root)
        addIMRSoil(on: root)
        addIMRCloth(on: root)
        addIMRBase(on: root)
        addIMRShadow(on: root)
        polishSoftNumberTagBarnMossCrestMaterials(on: root)
    }

    private static func addIMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMRStems(on root: SCNNode) {
        if root.childNode(withName: "htIMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMRBees(on root: SCNNode) {
        if root.childNode(withName: "htIMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMRDew(on root: SCNNode) {
        if root.childNode(withName: "htIMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMRStone(on root: SCNNode) {
        if root.childNode(withName: "htIMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMRBase(on root: SCNNode) {
        if root.childNode(withName: "htIMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNumberTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
