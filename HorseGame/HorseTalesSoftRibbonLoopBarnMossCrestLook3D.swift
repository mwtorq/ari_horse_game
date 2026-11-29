import SceneKit
import UIKit

/// Soft HT SoftRibbonLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRibbonLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIOTBlooms(on: root)
        addIOTStems(on: root)
        addIOTLeaves(on: root)
        addIOTBees(on: root)
        addIOTDew(on: root)
        addIOTGrass(on: root)
        addIOTButterfly(on: root)
        addIOTStone(on: root)
        addIOTSoil(on: root)
        addIOTCloth(on: root)
        addIOTBase(on: root)
        addIOTShadow(on: root)
        polishSoftRibbonLoopBarnMossCrestMaterials(on: root)
    }

    private static func addIOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRibbonLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOTStems(on root: SCNNode) {
        if root.childNode(withName: "htIOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRibbonLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRibbonLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIOTBees(on root: SCNNode) {
        if root.childNode(withName: "htIOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRibbonLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOTDew(on root: SCNNode) {
        if root.childNode(withName: "htIOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRibbonLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htIOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRibbonLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRibbonLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIOTStone(on root: SCNNode) {
        if root.childNode(withName: "htIOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRibbonLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htIOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htIOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOTBase(on root: SCNNode) {
        if root.childNode(withName: "htIOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htIOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIOTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRibbonLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRibbonLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
