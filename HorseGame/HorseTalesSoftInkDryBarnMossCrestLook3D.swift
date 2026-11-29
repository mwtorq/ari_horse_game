import SceneKit
import UIKit

/// Soft HT SoftInkDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJLTBlooms(on: root)
        addJLTStems(on: root)
        addJLTLeaves(on: root)
        addJLTBees(on: root)
        addJLTDew(on: root)
        addJLTGrass(on: root)
        addJLTButterfly(on: root)
        addJLTStone(on: root)
        addJLTSoil(on: root)
        addJLTCloth(on: root)
        addJLTBase(on: root)
        addJLTShadow(on: root)
        polishSoftInkDryBarnMossCrestMaterials(on: root)
    }

    private static func addJLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLTStems(on root: SCNNode) {
        if root.childNode(withName: "htJLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJLTBees(on root: SCNNode) {
        if root.childNode(withName: "htJLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLTDew(on root: SCNNode) {
        if root.childNode(withName: "htJLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJLTStone(on root: SCNNode) {
        if root.childNode(withName: "htJLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLTBase(on root: SCNNode) {
        if root.childNode(withName: "htJLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJLTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softInkDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
