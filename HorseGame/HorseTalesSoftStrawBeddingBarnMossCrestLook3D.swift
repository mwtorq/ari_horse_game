import SceneKit
import UIKit

/// Soft HT SoftStrawBeddingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrawBeddingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQMBlooms(on: root)
        addFQMStems(on: root)
        addFQMLeaves(on: root)
        addFQMBees(on: root)
        addFQMDew(on: root)
        addFQMGrass(on: root)
        addFQMButterfly(on: root)
        addFQMStone(on: root)
        addFQMSoil(on: root)
        addFQMCloth(on: root)
        addFQMBase(on: root)
        addFQMShadow(on: root)
        polishSoftStrawBeddingBarnMossCrestMaterials(on: root)
    }

    private static func addFQMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrawBeddingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQMStems(on root: SCNNode) {
        if root.childNode(withName: "htFQMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrawBeddingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrawBeddingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQMBees(on root: SCNNode) {
        if root.childNode(withName: "htFQMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrawBeddingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQMDew(on root: SCNNode) {
        if root.childNode(withName: "htFQMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrawBeddingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrawBeddingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrawBeddingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQMStone(on root: SCNNode) {
        if root.childNode(withName: "htFQMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrawBeddingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrawBeddingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrawBeddingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQMBase(on root: SCNNode) {
        if root.childNode(withName: "htFQMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrawBeddingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softStrawBeddingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrawBeddingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
