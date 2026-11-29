import SceneKit
import UIKit

/// Soft HT SoftRaspShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaspShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASSBlooms(on: root)
        addASSStems(on: root)
        addASSLeaves(on: root)
        addASSBees(on: root)
        addASSDew(on: root)
        addASSGrass(on: root)
        addASSButterfly(on: root)
        addASSStone(on: root)
        addASSSoil(on: root)
        addASSCloth(on: root)
        addASSBase(on: root)
        addASSShadow(on: root)
        polishSoftRaspShelfMossCrestMaterials(on: root)
    }

    private static func addASSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaspShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASSStems(on root: SCNNode) {
        if root.childNode(withName: "htASSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaspShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaspShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASSBees(on root: SCNNode) {
        if root.childNode(withName: "htASSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaspShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASSDew(on root: SCNNode) {
        if root.childNode(withName: "htASSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaspShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASSGrass(on root: SCNNode) {
        if root.childNode(withName: "htASSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaspShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaspShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASSStone(on root: SCNNode) {
        if root.childNode(withName: "htASSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaspShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASSSoil(on root: SCNNode) {
        if root.childNode(withName: "htASSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASSCloth(on root: SCNNode) {
        if root.childNode(withName: "htASSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASSBase(on root: SCNNode) {
        if root.childNode(withName: "htASSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASSShadow(on root: SCNNode) {
        if root.childNode(withName: "htASSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaspShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
