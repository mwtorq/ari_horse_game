import SceneKit
import UIKit

/// Soft HT SoftRibbonPinkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonPinkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addINSBlooms(on: root)
        addINSStems(on: root)
        addINSLeaves(on: root)
        addINSBees(on: root)
        addINSDew(on: root)
        addINSGrass(on: root)
        addINSButterfly(on: root)
        addINSStone(on: root)
        addINSSoil(on: root)
        addINSCloth(on: root)
        addINSBase(on: root)
        addINSShadow(on: root)
        polishSoftRibbonPinkBarnMossCrestMaterials(on: root)
    }

    private static func addINSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htINSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonPinkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINSStems(on root: SCNNode) {
        if root.childNode(withName: "htINSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonPinkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htINSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonPinkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addINSBees(on root: SCNNode) {
        if root.childNode(withName: "htINSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonPinkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINSDew(on root: SCNNode) {
        if root.childNode(withName: "htINSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonPinkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addINSGrass(on root: SCNNode) {
        if root.childNode(withName: "htINSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonPinkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addINSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htINSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonPinkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addINSStone(on root: SCNNode) {
        if root.childNode(withName: "htINSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonPinkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addINSSoil(on root: SCNNode) {
        if root.childNode(withName: "htINSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonPinkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINSCloth(on root: SCNNode) {
        if root.childNode(withName: "htINSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonPinkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINSBase(on root: SCNNode) {
        if root.childNode(withName: "htINSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonPinkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addINSShadow(on root: SCNNode) {
        if root.childNode(withName: "htINSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htINSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRibbonPinkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonPinkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
