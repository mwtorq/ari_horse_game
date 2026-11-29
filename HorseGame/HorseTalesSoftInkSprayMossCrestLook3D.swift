import SceneKit
import UIKit

/// Soft HT SoftInkSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLIBlooms(on: root)
        addJLIStems(on: root)
        addJLILeaves(on: root)
        addJLIBees(on: root)
        addJLIDew(on: root)
        addJLIGrass(on: root)
        addJLIButterfly(on: root)
        addJLIStone(on: root)
        addJLISoil(on: root)
        addJLICloth(on: root)
        addJLIBase(on: root)
        addJLIShadow(on: root)
        polishSoftInkSprayMossCrestMaterials(on: root)
    }

    private static func addJLIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLIStems(on root: SCNNode) {
        if root.childNode(withName: "htJLIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLIBees(on root: SCNNode) {
        if root.childNode(withName: "htJLIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLIDew(on root: SCNNode) {
        if root.childNode(withName: "htJLIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLIStone(on root: SCNNode) {
        if root.childNode(withName: "htJLIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLISoil(on root: SCNNode) {
        if root.childNode(withName: "htJLISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLICloth(on root: SCNNode) {
        if root.childNode(withName: "htJLICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLIBase(on root: SCNNode) {
        if root.childNode(withName: "htJLIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
