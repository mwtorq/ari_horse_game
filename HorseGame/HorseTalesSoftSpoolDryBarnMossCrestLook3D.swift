import SceneKit
import UIKit

/// Soft HT SoftSpoolDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBTBlooms(on: root)
        addKBTStems(on: root)
        addKBTLeaves(on: root)
        addKBTBees(on: root)
        addKBTDew(on: root)
        addKBTGrass(on: root)
        addKBTButterfly(on: root)
        addKBTStone(on: root)
        addKBTSoil(on: root)
        addKBTCloth(on: root)
        addKBTBase(on: root)
        addKBTShadow(on: root)
        polishSoftSpoolDryBarnMossCrestMaterials(on: root)
    }

    private static func addKBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBTStems(on root: SCNNode) {
        if root.childNode(withName: "htKBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBTBees(on root: SCNNode) {
        if root.childNode(withName: "htKBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBTDew(on root: SCNNode) {
        if root.childNode(withName: "htKBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBTStone(on root: SCNNode) {
        if root.childNode(withName: "htKBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBTBase(on root: SCNNode) {
        if root.childNode(withName: "htKBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpoolDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
