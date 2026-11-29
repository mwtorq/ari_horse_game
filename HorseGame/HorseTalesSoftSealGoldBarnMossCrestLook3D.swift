import SceneKit
import UIKit

/// Soft HT SoftSealGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJSBlooms(on: root)
        addJJSStems(on: root)
        addJJSLeaves(on: root)
        addJJSBees(on: root)
        addJJSDew(on: root)
        addJJSGrass(on: root)
        addJJSButterfly(on: root)
        addJJSStone(on: root)
        addJJSSoil(on: root)
        addJJSCloth(on: root)
        addJJSBase(on: root)
        addJJSShadow(on: root)
        polishSoftSealGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJSStems(on root: SCNNode) {
        if root.childNode(withName: "htJJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJSBees(on root: SCNNode) {
        if root.childNode(withName: "htJJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJSDew(on root: SCNNode) {
        if root.childNode(withName: "htJJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJSStone(on root: SCNNode) {
        if root.childNode(withName: "htJJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJSBase(on root: SCNNode) {
        if root.childNode(withName: "htJJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSealGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
