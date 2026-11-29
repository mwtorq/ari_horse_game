import SceneKit
import UIKit

/// Soft HT SoftDrawbarMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawbarMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCBTBlooms(on: root)
        addCBTStems(on: root)
        addCBTLeaves(on: root)
        addCBTBees(on: root)
        addCBTDew(on: root)
        addCBTGrass(on: root)
        addCBTButterfly(on: root)
        addCBTStone(on: root)
        addCBTSoil(on: root)
        addCBTCloth(on: root)
        addCBTBase(on: root)
        addCBTShadow(on: root)
        polishSoftDrawbarMossCrestMaterials(on: root)
    }

    private static func addCBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawbarMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBTStems(on root: SCNNode) {
        if root.childNode(withName: "htCBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawbarMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawbarMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCBTBees(on root: SCNNode) {
        if root.childNode(withName: "htCBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawbarMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBTDew(on root: SCNNode) {
        if root.childNode(withName: "htCBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawbarMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawbarMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawbarMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCBTStone(on root: SCNNode) {
        if root.childNode(withName: "htCBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawbarMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawbarMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawbarMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBTBase(on root: SCNNode) {
        if root.childNode(withName: "htCBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawbarMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCBTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrawbarMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawbarMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
