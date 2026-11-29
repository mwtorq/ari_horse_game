import SceneKit
import UIKit

/// Soft HT SoftVetKitVaccineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitVaccineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLZBlooms(on: root)
        addHLZStems(on: root)
        addHLZLeaves(on: root)
        addHLZBees(on: root)
        addHLZDew(on: root)
        addHLZGrass(on: root)
        addHLZButterfly(on: root)
        addHLZStone(on: root)
        addHLZSoil(on: root)
        addHLZCloth(on: root)
        addHLZBase(on: root)
        addHLZShadow(on: root)
        polishSoftVetKitVaccineMossCrestMaterials(on: root)
    }

    private static func addHLZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitVaccineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLZStems(on root: SCNNode) {
        if root.childNode(withName: "htHLZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitVaccineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitVaccineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLZBees(on root: SCNNode) {
        if root.childNode(withName: "htHLZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitVaccineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLZDew(on root: SCNNode) {
        if root.childNode(withName: "htHLZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitVaccineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLZGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitVaccineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitVaccineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLZStone(on root: SCNNode) {
        if root.childNode(withName: "htHLZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitVaccineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLZSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitVaccineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLZCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitVaccineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLZBase(on root: SCNNode) {
        if root.childNode(withName: "htHLZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitVaccineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLZShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softVetKitVaccineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitVaccineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
