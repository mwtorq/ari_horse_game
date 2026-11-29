import SceneKit
import UIKit

/// Soft HT SoftSaddleSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPSBlooms(on: root)
        addHPSStems(on: root)
        addHPSLeaves(on: root)
        addHPSBees(on: root)
        addHPSDew(on: root)
        addHPSGrass(on: root)
        addHPSButterfly(on: root)
        addHPSStone(on: root)
        addHPSSoil(on: root)
        addHPSCloth(on: root)
        addHPSBase(on: root)
        addHPSShadow(on: root)
        polishSoftSaddleSoapBarnMossCrestMaterials(on: root)
    }

    private static func addHPSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPSStems(on root: SCNNode) {
        if root.childNode(withName: "htHPSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPSBees(on root: SCNNode) {
        if root.childNode(withName: "htHPSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPSDew(on root: SCNNode) {
        if root.childNode(withName: "htHPSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPSStone(on root: SCNNode) {
        if root.childNode(withName: "htHPSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHPSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHPSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPSBase(on root: SCNNode) {
        if root.childNode(withName: "htHPSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
