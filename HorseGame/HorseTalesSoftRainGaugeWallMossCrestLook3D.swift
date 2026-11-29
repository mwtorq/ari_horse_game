import SceneKit
import UIKit

/// Soft HT SoftRainGaugeWallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainGaugeWallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBSBlooms(on: root)
        addEBSStems(on: root)
        addEBSLeaves(on: root)
        addEBSBees(on: root)
        addEBSDew(on: root)
        addEBSGrass(on: root)
        addEBSButterfly(on: root)
        addEBSStone(on: root)
        addEBSSoil(on: root)
        addEBSCloth(on: root)
        addEBSBase(on: root)
        addEBSShadow(on: root)
        polishSoftRainGaugeWallMossCrestMaterials(on: root)
    }

    private static func addEBSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainGaugeWallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBSStems(on root: SCNNode) {
        if root.childNode(withName: "htEBSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainGaugeWallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainGaugeWallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBSBees(on root: SCNNode) {
        if root.childNode(withName: "htEBSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainGaugeWallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBSDew(on root: SCNNode) {
        if root.childNode(withName: "htEBSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainGaugeWallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainGaugeWallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainGaugeWallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBSStone(on root: SCNNode) {
        if root.childNode(withName: "htEBSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainGaugeWallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainGaugeWallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainGaugeWallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBSBase(on root: SCNNode) {
        if root.childNode(withName: "htEBSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainGaugeWallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRainGaugeWallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainGaugeWallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
