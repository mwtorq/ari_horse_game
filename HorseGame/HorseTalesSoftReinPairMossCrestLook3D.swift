import SceneKit
import UIKit

/// Soft HT SoftReinPairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReinPairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVABlooms(on: root)
        addHVAStems(on: root)
        addHVALeaves(on: root)
        addHVABees(on: root)
        addHVADew(on: root)
        addHVAGrass(on: root)
        addHVAButterfly(on: root)
        addHVAStone(on: root)
        addHVASoil(on: root)
        addHVACloth(on: root)
        addHVABase(on: root)
        addHVAShadow(on: root)
        polishSoftReinPairMossCrestMaterials(on: root)
    }

    private static func addHVABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softReinPairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVAStems(on root: SCNNode) {
        if root.childNode(withName: "htHVAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softReinPairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softReinPairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVABees(on root: SCNNode) {
        if root.childNode(withName: "htHVABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softReinPairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVADew(on root: SCNNode) {
        if root.childNode(withName: "htHVADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softReinPairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softReinPairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softReinPairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVAStone(on root: SCNNode) {
        if root.childNode(withName: "htHVAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softReinPairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVASoil(on root: SCNNode) {
        if root.childNode(withName: "htHVASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinPairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVACloth(on root: SCNNode) {
        if root.childNode(withName: "htHVACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinPairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVABase(on root: SCNNode) {
        if root.childNode(withName: "htHVABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinPairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softReinPairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReinPairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
