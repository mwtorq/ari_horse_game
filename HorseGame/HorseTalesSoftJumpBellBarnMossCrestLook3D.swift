import SceneKit
import UIKit

/// Soft HT SoftJumpBellBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJumpBellBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFABlooms(on: root)
        addHFAStems(on: root)
        addHFALeaves(on: root)
        addHFABees(on: root)
        addHFADew(on: root)
        addHFAGrass(on: root)
        addHFAButterfly(on: root)
        addHFAStone(on: root)
        addHFASoil(on: root)
        addHFACloth(on: root)
        addHFABase(on: root)
        addHFAShadow(on: root)
        polishSoftJumpBellBarnMossCrestMaterials(on: root)
    }

    private static func addHFABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softJumpBellBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFAStems(on root: SCNNode) {
        if root.childNode(withName: "htHFAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softJumpBellBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softJumpBellBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFABees(on root: SCNNode) {
        if root.childNode(withName: "htHFABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softJumpBellBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFADew(on root: SCNNode) {
        if root.childNode(withName: "htHFADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softJumpBellBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softJumpBellBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softJumpBellBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFAStone(on root: SCNNode) {
        if root.childNode(withName: "htHFAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softJumpBellBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFASoil(on root: SCNNode) {
        if root.childNode(withName: "htHFASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpBellBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFACloth(on root: SCNNode) {
        if root.childNode(withName: "htHFACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpBellBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFABase(on root: SCNNode) {
        if root.childNode(withName: "htHFABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpBellBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softJumpBellBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJumpBellBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
