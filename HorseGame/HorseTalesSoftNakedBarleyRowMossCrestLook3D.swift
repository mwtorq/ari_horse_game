import SceneKit
import UIKit

/// Soft HT SoftNakedBarleyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNakedBarleyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAESBlooms(on: root)
        addAESStems(on: root)
        addAESLeaves(on: root)
        addAESBees(on: root)
        addAESDew(on: root)
        addAESGrass(on: root)
        addAESButterfly(on: root)
        addAESStone(on: root)
        addAESSoil(on: root)
        addAESCloth(on: root)
        addAESBase(on: root)
        addAESShadow(on: root)
        polishSoftNakedBarleyRowMossCrestMaterials(on: root)
    }

    private static func addAESBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAESBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softNakedBarleyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAESStems(on root: SCNNode) {
        if root.childNode(withName: "htAESStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softNakedBarleyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAESLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAESLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softNakedBarleyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAESBees(on root: SCNNode) {
        if root.childNode(withName: "htAESBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softNakedBarleyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAESDew(on root: SCNNode) {
        if root.childNode(withName: "htAESDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softNakedBarleyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAESGrass(on root: SCNNode) {
        if root.childNode(withName: "htAESGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softNakedBarleyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAESButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAESButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softNakedBarleyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAESStone(on root: SCNNode) {
        if root.childNode(withName: "htAESStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softNakedBarleyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAESSoil(on root: SCNNode) {
        if root.childNode(withName: "htAESSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNakedBarleyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAESCloth(on root: SCNNode) {
        if root.childNode(withName: "htAESCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNakedBarleyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAESBase(on root: SCNNode) {
        if root.childNode(withName: "htAESBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNakedBarleyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAESShadow(on root: SCNNode) {
        if root.childNode(withName: "htAESShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAESShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softNakedBarleyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNakedBarleyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
