import SceneKit
import UIKit

/// Soft HT SoftTapeMeasureMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTapeMeasureMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCYTBlooms(on: root)
        addCYTStems(on: root)
        addCYTLeaves(on: root)
        addCYTBees(on: root)
        addCYTDew(on: root)
        addCYTGrass(on: root)
        addCYTButterfly(on: root)
        addCYTStone(on: root)
        addCYTSoil(on: root)
        addCYTCloth(on: root)
        addCYTBase(on: root)
        addCYTShadow(on: root)
        polishSoftTapeMeasureMossCrestMaterials(on: root)
    }

    private static func addCYTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCYTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTapeMeasureMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYTStems(on root: SCNNode) {
        if root.childNode(withName: "htCYTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTapeMeasureMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCYTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTapeMeasureMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCYTBees(on root: SCNNode) {
        if root.childNode(withName: "htCYTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTapeMeasureMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYTDew(on root: SCNNode) {
        if root.childNode(withName: "htCYTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTapeMeasureMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCYTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCYTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTapeMeasureMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCYTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCYTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTapeMeasureMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCYTStone(on root: SCNNode) {
        if root.childNode(withName: "htCYTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTapeMeasureMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCYTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCYTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTapeMeasureMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCYTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTapeMeasureMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYTBase(on root: SCNNode) {
        if root.childNode(withName: "htCYTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTapeMeasureMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCYTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCYTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCYTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTapeMeasureMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTapeMeasureMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
