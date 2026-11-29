import SceneKit
import UIKit

/// Soft HT SoftMedalGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQABlooms(on: root)
        addIQAStems(on: root)
        addIQALeaves(on: root)
        addIQABees(on: root)
        addIQADew(on: root)
        addIQAGrass(on: root)
        addIQAButterfly(on: root)
        addIQAStone(on: root)
        addIQASoil(on: root)
        addIQACloth(on: root)
        addIQABase(on: root)
        addIQAShadow(on: root)
        polishSoftMedalGoldBarnMossCrestMaterials(on: root)
    }

    private static func addIQABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQAStems(on root: SCNNode) {
        if root.childNode(withName: "htIQAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQABees(on root: SCNNode) {
        if root.childNode(withName: "htIQABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQADew(on root: SCNNode) {
        if root.childNode(withName: "htIQADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQAStone(on root: SCNNode) {
        if root.childNode(withName: "htIQAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQASoil(on root: SCNNode) {
        if root.childNode(withName: "htIQASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQACloth(on root: SCNNode) {
        if root.childNode(withName: "htIQACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQABase(on root: SCNNode) {
        if root.childNode(withName: "htIQABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softMedalGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
