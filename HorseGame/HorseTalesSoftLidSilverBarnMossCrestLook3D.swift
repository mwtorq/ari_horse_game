import SceneKit
import UIKit

/// Soft HT SoftLidSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLidSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZTBlooms(on: root)
        addJZTStems(on: root)
        addJZTLeaves(on: root)
        addJZTBees(on: root)
        addJZTDew(on: root)
        addJZTGrass(on: root)
        addJZTButterfly(on: root)
        addJZTStone(on: root)
        addJZTSoil(on: root)
        addJZTCloth(on: root)
        addJZTBase(on: root)
        addJZTShadow(on: root)
        polishSoftLidSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJZTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLidSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZTStems(on root: SCNNode) {
        if root.childNode(withName: "htJZTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLidSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLidSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZTBees(on root: SCNNode) {
        if root.childNode(withName: "htJZTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLidSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZTDew(on root: SCNNode) {
        if root.childNode(withName: "htJZTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLidSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLidSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLidSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZTStone(on root: SCNNode) {
        if root.childNode(withName: "htJZTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLidSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZTBase(on root: SCNNode) {
        if root.childNode(withName: "htJZTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLidSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLidSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
