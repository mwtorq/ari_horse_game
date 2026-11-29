import SceneKit
import UIKit

/// Soft HT SoftScrollGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJIMBlooms(on: root)
        addJIMStems(on: root)
        addJIMLeaves(on: root)
        addJIMBees(on: root)
        addJIMDew(on: root)
        addJIMGrass(on: root)
        addJIMButterfly(on: root)
        addJIMStone(on: root)
        addJIMSoil(on: root)
        addJIMCloth(on: root)
        addJIMBase(on: root)
        addJIMShadow(on: root)
        polishSoftScrollGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJIMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJIMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIMStems(on root: SCNNode) {
        if root.childNode(withName: "htJIMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJIMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJIMBees(on root: SCNNode) {
        if root.childNode(withName: "htJIMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIMDew(on root: SCNNode) {
        if root.childNode(withName: "htJIMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJIMGrass(on root: SCNNode) {
        if root.childNode(withName: "htJIMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJIMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJIMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJIMStone(on root: SCNNode) {
        if root.childNode(withName: "htJIMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJIMSoil(on root: SCNNode) {
        if root.childNode(withName: "htJIMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIMCloth(on root: SCNNode) {
        if root.childNode(withName: "htJIMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIMBase(on root: SCNNode) {
        if root.childNode(withName: "htJIMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJIMShadow(on root: SCNNode) {
        if root.childNode(withName: "htJIMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJIMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softScrollGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
