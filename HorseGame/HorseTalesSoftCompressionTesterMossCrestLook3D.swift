import SceneKit
import UIKit

/// Soft HT SoftCompressionTesterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompressionTesterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDABlooms(on: root)
        addEDAStems(on: root)
        addEDALeaves(on: root)
        addEDABees(on: root)
        addEDADew(on: root)
        addEDAGrass(on: root)
        addEDAButterfly(on: root)
        addEDAStone(on: root)
        addEDASoil(on: root)
        addEDACloth(on: root)
        addEDABase(on: root)
        addEDAShadow(on: root)
        polishSoftCompressionTesterMossCrestMaterials(on: root)
    }

    private static func addEDABlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompressionTesterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDAStems(on root: SCNNode) {
        if root.childNode(withName: "htEDAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompressionTesterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDALeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompressionTesterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDABees(on root: SCNNode) {
        if root.childNode(withName: "htEDABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompressionTesterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDADew(on root: SCNNode) {
        if root.childNode(withName: "htEDADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompressionTesterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDAGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompressionTesterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompressionTesterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDAStone(on root: SCNNode) {
        if root.childNode(withName: "htEDAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompressionTesterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDASoil(on root: SCNNode) {
        if root.childNode(withName: "htEDASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompressionTesterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDACloth(on root: SCNNode) {
        if root.childNode(withName: "htEDACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompressionTesterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDABase(on root: SCNNode) {
        if root.childNode(withName: "htEDABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompressionTesterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDAShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCompressionTesterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompressionTesterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
