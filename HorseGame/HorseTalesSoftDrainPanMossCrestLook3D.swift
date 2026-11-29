import SceneKit
import UIKit

/// Soft HT SoftDrainPanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrainPanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQTBlooms(on: root)
        addCQTStems(on: root)
        addCQTLeaves(on: root)
        addCQTBees(on: root)
        addCQTDew(on: root)
        addCQTGrass(on: root)
        addCQTButterfly(on: root)
        addCQTStone(on: root)
        addCQTSoil(on: root)
        addCQTCloth(on: root)
        addCQTBase(on: root)
        addCQTShadow(on: root)
        polishSoftDrainPanMossCrestMaterials(on: root)
    }

    private static func addCQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrainPanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQTStems(on root: SCNNode) {
        if root.childNode(withName: "htCQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrainPanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrainPanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQTBees(on root: SCNNode) {
        if root.childNode(withName: "htCQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrainPanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQTDew(on root: SCNNode) {
        if root.childNode(withName: "htCQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrainPanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrainPanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrainPanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQTStone(on root: SCNNode) {
        if root.childNode(withName: "htCQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrainPanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrainPanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrainPanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQTBase(on root: SCNNode) {
        if root.childNode(withName: "htCQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrainPanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDrainPanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrainPanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
