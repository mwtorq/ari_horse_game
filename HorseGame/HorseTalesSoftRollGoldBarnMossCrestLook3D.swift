import SceneKit
import UIKit

/// Soft HT SoftRollGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSIBlooms(on: root)
        addJSIStems(on: root)
        addJSILeaves(on: root)
        addJSIBees(on: root)
        addJSIDew(on: root)
        addJSIGrass(on: root)
        addJSIButterfly(on: root)
        addJSIStone(on: root)
        addJSISoil(on: root)
        addJSICloth(on: root)
        addJSIBase(on: root)
        addJSIShadow(on: root)
        polishSoftRollGoldBarnMossCrestMaterials(on: root)
    }

    private static func addJSIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSIStems(on root: SCNNode) {
        if root.childNode(withName: "htJSIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSIBees(on root: SCNNode) {
        if root.childNode(withName: "htJSIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSIDew(on root: SCNNode) {
        if root.childNode(withName: "htJSIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSIStone(on root: SCNNode) {
        if root.childNode(withName: "htJSIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSISoil(on root: SCNNode) {
        if root.childNode(withName: "htJSISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSICloth(on root: SCNNode) {
        if root.childNode(withName: "htJSICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSIBase(on root: SCNNode) {
        if root.childNode(withName: "htJSIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRollGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
