import SceneKit
import UIKit

/// Soft HT SoftGrainBinSiloMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainBinSiloMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUABlooms(on: root)
        addGUAStems(on: root)
        addGUALeaves(on: root)
        addGUABees(on: root)
        addGUADew(on: root)
        addGUAGrass(on: root)
        addGUAButterfly(on: root)
        addGUAStone(on: root)
        addGUASoil(on: root)
        addGUACloth(on: root)
        addGUABase(on: root)
        addGUAShadow(on: root)
        polishSoftGrainBinSiloMossCrestMaterials(on: root)
    }

    private static func addGUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainBinSiloMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUAStems(on root: SCNNode) {
        if root.childNode(withName: "htGUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainBinSiloMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainBinSiloMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUABees(on root: SCNNode) {
        if root.childNode(withName: "htGUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainBinSiloMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUADew(on root: SCNNode) {
        if root.childNode(withName: "htGUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainBinSiloMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainBinSiloMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainBinSiloMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUAStone(on root: SCNNode) {
        if root.childNode(withName: "htGUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainBinSiloMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUASoil(on root: SCNNode) {
        if root.childNode(withName: "htGUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinSiloMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUACloth(on root: SCNNode) {
        if root.childNode(withName: "htGUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinSiloMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUABase(on root: SCNNode) {
        if root.childNode(withName: "htGUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinSiloMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softGrainBinSiloMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainBinSiloMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
