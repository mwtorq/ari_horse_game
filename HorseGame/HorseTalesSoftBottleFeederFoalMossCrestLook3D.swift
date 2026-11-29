import SceneKit
import UIKit

/// Soft HT SoftBottleFeederFoalMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBottleFeederFoalMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCSBlooms(on: root)
        addGCSStems(on: root)
        addGCSLeaves(on: root)
        addGCSBees(on: root)
        addGCSDew(on: root)
        addGCSGrass(on: root)
        addGCSButterfly(on: root)
        addGCSStone(on: root)
        addGCSSoil(on: root)
        addGCSCloth(on: root)
        addGCSBase(on: root)
        addGCSShadow(on: root)
        polishSoftBottleFeederFoalMossCrestMaterials(on: root)
    }

    private static func addGCSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBottleFeederFoalMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCSStems(on root: SCNNode) {
        if root.childNode(withName: "htGCSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBottleFeederFoalMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBottleFeederFoalMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCSBees(on root: SCNNode) {
        if root.childNode(withName: "htGCSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBottleFeederFoalMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCSDew(on root: SCNNode) {
        if root.childNode(withName: "htGCSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBottleFeederFoalMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBottleFeederFoalMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBottleFeederFoalMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCSStone(on root: SCNNode) {
        if root.childNode(withName: "htGCSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBottleFeederFoalMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBottleFeederFoalMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBottleFeederFoalMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCSBase(on root: SCNNode) {
        if root.childNode(withName: "htGCSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBottleFeederFoalMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBottleFeederFoalMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBottleFeederFoalMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
