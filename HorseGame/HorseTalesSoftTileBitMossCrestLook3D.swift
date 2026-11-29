import SceneKit
import UIKit

/// Soft HT SoftTileBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTileBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDWBlooms(on: root)
        addDDWStems(on: root)
        addDDWLeaves(on: root)
        addDDWBees(on: root)
        addDDWDew(on: root)
        addDDWGrass(on: root)
        addDDWButterfly(on: root)
        addDDWStone(on: root)
        addDDWSoil(on: root)
        addDDWCloth(on: root)
        addDDWBase(on: root)
        addDDWShadow(on: root)
        polishSoftTileBitMossCrestMaterials(on: root)
    }

    private static func addDDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTileBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDWStems(on root: SCNNode) {
        if root.childNode(withName: "htDDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTileBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTileBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDWBees(on root: SCNNode) {
        if root.childNode(withName: "htDDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTileBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDWDew(on root: SCNNode) {
        if root.childNode(withName: "htDDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTileBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTileBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTileBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDWStone(on root: SCNNode) {
        if root.childNode(withName: "htDDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTileBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDWBase(on root: SCNNode) {
        if root.childNode(withName: "htDDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTileBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTileBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
