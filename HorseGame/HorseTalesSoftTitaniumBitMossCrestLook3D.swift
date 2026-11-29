import SceneKit
import UIKit

/// Soft HT SoftTitaniumBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTitaniumBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEESBlooms(on: root)
        addEESStems(on: root)
        addEESLeaves(on: root)
        addEESBees(on: root)
        addEESDew(on: root)
        addEESGrass(on: root)
        addEESButterfly(on: root)
        addEESStone(on: root)
        addEESSoil(on: root)
        addEESCloth(on: root)
        addEESBase(on: root)
        addEESShadow(on: root)
        polishSoftTitaniumBitMossCrestMaterials(on: root)
    }

    private static func addEESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTitaniumBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEESStems(on root: SCNNode) {
        if root.childNode(withName: "htEESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTitaniumBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTitaniumBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEESBees(on root: SCNNode) {
        if root.childNode(withName: "htEESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTitaniumBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEESDew(on root: SCNNode) {
        if root.childNode(withName: "htEESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTitaniumBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEESGrass(on root: SCNNode) {
        if root.childNode(withName: "htEESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTitaniumBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTitaniumBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEESStone(on root: SCNNode) {
        if root.childNode(withName: "htEESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTitaniumBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEESSoil(on root: SCNNode) {
        if root.childNode(withName: "htEESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitaniumBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEESCloth(on root: SCNNode) {
        if root.childNode(withName: "htEESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitaniumBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEESBase(on root: SCNNode) {
        if root.childNode(withName: "htEESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitaniumBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEESShadow(on root: SCNNode) {
        if root.childNode(withName: "htEESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEESShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTitaniumBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTitaniumBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
