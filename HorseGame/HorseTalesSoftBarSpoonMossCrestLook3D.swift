import SceneKit
import UIKit

/// Soft HT SoftBarSpoonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarSpoonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDXTBlooms(on: root)
        addDXTStems(on: root)
        addDXTLeaves(on: root)
        addDXTBees(on: root)
        addDXTDew(on: root)
        addDXTGrass(on: root)
        addDXTButterfly(on: root)
        addDXTStone(on: root)
        addDXTSoil(on: root)
        addDXTCloth(on: root)
        addDXTBase(on: root)
        addDXTShadow(on: root)
        polishSoftBarSpoonMossCrestMaterials(on: root)
    }

    private static func addDXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarSpoonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXTStems(on root: SCNNode) {
        if root.childNode(withName: "htDXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarSpoonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarSpoonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDXTBees(on root: SCNNode) {
        if root.childNode(withName: "htDXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarSpoonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXTDew(on root: SCNNode) {
        if root.childNode(withName: "htDXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarSpoonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarSpoonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarSpoonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDXTStone(on root: SCNNode) {
        if root.childNode(withName: "htDXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarSpoonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarSpoonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarSpoonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXTBase(on root: SCNNode) {
        if root.childNode(withName: "htDXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarSpoonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDXTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarSpoonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarSpoonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
