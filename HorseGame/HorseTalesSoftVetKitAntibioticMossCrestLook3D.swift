import SceneKit
import UIKit

/// Soft HT SoftVetKitAntibioticMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitAntibioticMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLYBlooms(on: root)
        addHLYStems(on: root)
        addHLYLeaves(on: root)
        addHLYBees(on: root)
        addHLYDew(on: root)
        addHLYGrass(on: root)
        addHLYButterfly(on: root)
        addHLYStone(on: root)
        addHLYSoil(on: root)
        addHLYCloth(on: root)
        addHLYBase(on: root)
        addHLYShadow(on: root)
        polishSoftVetKitAntibioticMossCrestMaterials(on: root)
    }

    private static func addHLYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitAntibioticMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLYStems(on root: SCNNode) {
        if root.childNode(withName: "htHLYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitAntibioticMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitAntibioticMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLYBees(on root: SCNNode) {
        if root.childNode(withName: "htHLYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitAntibioticMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLYDew(on root: SCNNode) {
        if root.childNode(withName: "htHLYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitAntibioticMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitAntibioticMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitAntibioticMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLYStone(on root: SCNNode) {
        if root.childNode(withName: "htHLYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitAntibioticMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitAntibioticMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitAntibioticMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLYBase(on root: SCNNode) {
        if root.childNode(withName: "htHLYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitAntibioticMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softVetKitAntibioticMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitAntibioticMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
