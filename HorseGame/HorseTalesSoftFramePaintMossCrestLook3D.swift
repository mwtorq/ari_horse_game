import SceneKit
import UIKit

/// Soft HT SoftFramePaintMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFramePaintMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQTBlooms(on: root)
        addEQTStems(on: root)
        addEQTLeaves(on: root)
        addEQTBees(on: root)
        addEQTDew(on: root)
        addEQTGrass(on: root)
        addEQTButterfly(on: root)
        addEQTStone(on: root)
        addEQTSoil(on: root)
        addEQTCloth(on: root)
        addEQTBase(on: root)
        addEQTShadow(on: root)
        polishSoftFramePaintMossCrestMaterials(on: root)
    }

    private static func addEQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFramePaintMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQTStems(on root: SCNNode) {
        if root.childNode(withName: "htEQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFramePaintMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFramePaintMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQTBees(on root: SCNNode) {
        if root.childNode(withName: "htEQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFramePaintMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQTDew(on root: SCNNode) {
        if root.childNode(withName: "htEQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFramePaintMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFramePaintMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFramePaintMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQTStone(on root: SCNNode) {
        if root.childNode(withName: "htEQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFramePaintMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFramePaintMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFramePaintMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQTBase(on root: SCNNode) {
        if root.childNode(withName: "htEQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFramePaintMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFramePaintMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFramePaintMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
