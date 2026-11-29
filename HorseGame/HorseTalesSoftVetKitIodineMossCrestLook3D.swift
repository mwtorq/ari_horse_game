import SceneKit
import UIKit

/// Soft HT SoftVetKitIodineMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitIodineMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHLTBlooms(on: root)
        addHLTStems(on: root)
        addHLTLeaves(on: root)
        addHLTBees(on: root)
        addHLTDew(on: root)
        addHLTGrass(on: root)
        addHLTButterfly(on: root)
        addHLTStone(on: root)
        addHLTSoil(on: root)
        addHLTCloth(on: root)
        addHLTBase(on: root)
        addHLTShadow(on: root)
        polishSoftVetKitIodineMossCrestMaterials(on: root)
    }

    private static func addHLTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHLTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitIodineMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLTStems(on root: SCNNode) {
        if root.childNode(withName: "htHLTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitIodineMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHLTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitIodineMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHLTBees(on root: SCNNode) {
        if root.childNode(withName: "htHLTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitIodineMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLTDew(on root: SCNNode) {
        if root.childNode(withName: "htHLTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitIodineMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHLTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHLTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitIodineMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHLTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHLTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitIodineMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHLTStone(on root: SCNNode) {
        if root.childNode(withName: "htHLTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitIodineMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHLTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHLTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitIodineMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHLTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitIodineMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLTBase(on root: SCNNode) {
        if root.childNode(withName: "htHLTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitIodineMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHLTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHLTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHLTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitIodineMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitIodineMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
