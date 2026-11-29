import SceneKit
import UIKit

/// Soft HT SoftJacobinPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJacobinPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOTBlooms(on: root)
        addBOTStems(on: root)
        addBOTLeaves(on: root)
        addBOTBees(on: root)
        addBOTDew(on: root)
        addBOTGrass(on: root)
        addBOTButterfly(on: root)
        addBOTStone(on: root)
        addBOTSoil(on: root)
        addBOTCloth(on: root)
        addBOTBase(on: root)
        addBOTShadow(on: root)
        polishSoftJacobinPigeonMossCrestMaterials(on: root)
    }

    private static func addBOTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softJacobinPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOTStems(on root: SCNNode) {
        if root.childNode(withName: "htBOTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softJacobinPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softJacobinPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOTBees(on root: SCNNode) {
        if root.childNode(withName: "htBOTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softJacobinPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOTDew(on root: SCNNode) {
        if root.childNode(withName: "htBOTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softJacobinPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softJacobinPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softJacobinPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOTStone(on root: SCNNode) {
        if root.childNode(withName: "htBOTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softJacobinPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacobinPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacobinPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOTBase(on root: SCNNode) {
        if root.childNode(withName: "htBOTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacobinPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softJacobinPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJacobinPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
