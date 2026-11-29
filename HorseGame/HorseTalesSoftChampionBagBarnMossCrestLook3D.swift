import SceneKit
import UIKit

/// Soft HT SoftChampionBagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionBagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBJBlooms(on: root)
        addJBJStems(on: root)
        addJBJLeaves(on: root)
        addJBJBees(on: root)
        addJBJDew(on: root)
        addJBJGrass(on: root)
        addJBJButterfly(on: root)
        addJBJStone(on: root)
        addJBJSoil(on: root)
        addJBJCloth(on: root)
        addJBJBase(on: root)
        addJBJShadow(on: root)
        polishSoftChampionBagBarnMossCrestMaterials(on: root)
    }

    private static func addJBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionBagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBJStems(on root: SCNNode) {
        if root.childNode(withName: "htJBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionBagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionBagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBJBees(on root: SCNNode) {
        if root.childNode(withName: "htJBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionBagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBJDew(on root: SCNNode) {
        if root.childNode(withName: "htJBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionBagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionBagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionBagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBJStone(on root: SCNNode) {
        if root.childNode(withName: "htJBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionBagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionBagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionBagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBJBase(on root: SCNNode) {
        if root.childNode(withName: "htJBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionBagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softChampionBagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionBagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
