import SceneKit
import UIKit

/// Soft HT SoftShieldBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJOTBlooms(on: root)
        addJOTStems(on: root)
        addJOTLeaves(on: root)
        addJOTBees(on: root)
        addJOTDew(on: root)
        addJOTGrass(on: root)
        addJOTButterfly(on: root)
        addJOTStone(on: root)
        addJOTSoil(on: root)
        addJOTCloth(on: root)
        addJOTBase(on: root)
        addJOTShadow(on: root)
        polishSoftShieldBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOTStems(on root: SCNNode) {
        if root.childNode(withName: "htJOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJOTBees(on root: SCNNode) {
        if root.childNode(withName: "htJOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOTDew(on root: SCNNode) {
        if root.childNode(withName: "htJOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJOTStone(on root: SCNNode) {
        if root.childNode(withName: "htJOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOTBase(on root: SCNNode) {
        if root.childNode(withName: "htJOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJOTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShieldBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
