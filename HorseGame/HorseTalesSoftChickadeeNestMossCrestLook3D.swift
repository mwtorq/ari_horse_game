import SceneKit
import UIKit

/// Soft HT SoftChickadeeNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickadeeNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBITBlooms(on: root)
        addBITStems(on: root)
        addBITLeaves(on: root)
        addBITBees(on: root)
        addBITDew(on: root)
        addBITGrass(on: root)
        addBITButterfly(on: root)
        addBITStone(on: root)
        addBITSoil(on: root)
        addBITCloth(on: root)
        addBITBase(on: root)
        addBITShadow(on: root)
        polishSoftChickadeeNestMossCrestMaterials(on: root)
    }

    private static func addBITBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBITBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickadeeNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBITStems(on root: SCNNode) {
        if root.childNode(withName: "htBITStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickadeeNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBITLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBITLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickadeeNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBITBees(on root: SCNNode) {
        if root.childNode(withName: "htBITBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickadeeNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBITDew(on root: SCNNode) {
        if root.childNode(withName: "htBITDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickadeeNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBITGrass(on root: SCNNode) {
        if root.childNode(withName: "htBITGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickadeeNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBITButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBITButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickadeeNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBITStone(on root: SCNNode) {
        if root.childNode(withName: "htBITStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickadeeNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBITSoil(on root: SCNNode) {
        if root.childNode(withName: "htBITSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChickadeeNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBITCloth(on root: SCNNode) {
        if root.childNode(withName: "htBITCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChickadeeNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBITBase(on root: SCNNode) {
        if root.childNode(withName: "htBITBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChickadeeNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBITShadow(on root: SCNNode) {
        if root.childNode(withName: "htBITShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBITShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChickadeeNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickadeeNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
