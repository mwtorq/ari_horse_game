import SceneKit
import UIKit

/// Soft HT SoftChampionHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBIBlooms(on: root)
        addJBIStems(on: root)
        addJBILeaves(on: root)
        addJBIBees(on: root)
        addJBIDew(on: root)
        addJBIGrass(on: root)
        addJBIButterfly(on: root)
        addJBIStone(on: root)
        addJBISoil(on: root)
        addJBICloth(on: root)
        addJBIBase(on: root)
        addJBIShadow(on: root)
        polishSoftChampionHookBarnMossCrestMaterials(on: root)
    }

    private static func addJBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBIStems(on root: SCNNode) {
        if root.childNode(withName: "htJBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBIBees(on root: SCNNode) {
        if root.childNode(withName: "htJBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBIDew(on root: SCNNode) {
        if root.childNode(withName: "htJBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBIStone(on root: SCNNode) {
        if root.childNode(withName: "htJBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBISoil(on root: SCNNode) {
        if root.childNode(withName: "htJBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBICloth(on root: SCNNode) {
        if root.childNode(withName: "htJBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBIBase(on root: SCNNode) {
        if root.childNode(withName: "htJBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChampionHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
