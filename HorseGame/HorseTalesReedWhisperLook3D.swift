import SceneKit
import UIKit

/// Soft HT ReedWhisper accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesReedWhisperLook3D {

    static func applyAll(on root: SCNNode) {
        addRwhBlooms(on: root)
        addRwhStems(on: root)
        addRwhLeaves(on: root)
        addRwhBees(on: root)
        addRwhDew(on: root)
        addRwhGrass(on: root)
        addRwhButterfly(on: root)
        addRwhStone(on: root)
        addRwhSoil(on: root)
        addRwhCloth(on: root)
        addRwhBase(on: root)
        addRwhShadow(on: root)
        polishReedWhisperMaterials(on: root)
    }

    private static func addRwhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRwhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.reedWhisperBloom(index: i)
            b.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.32, p.z + 0.25 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwhStems(on root: SCNNode) {
        if root.childNode(withName: "htRwhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.reedWhisperStem(index: i)
            st.position = SCNVector3(p.x + 0.9 + Float(i % 4) * 0.12, 0.16, p.z + 0.25 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRwhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.reedWhisperLeaf(index: i)
            l.position = SCNVector3(p.x + 0.85 + Float(i) * 0.12, 0.35, p.z + 0.2)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRwhBees(on root: SCNNode) {
        if root.childNode(withName: "htRwhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.reedWhisperBee(index: i)
            b.position = SCNVector3(p.x + 1.0 + Float(i) * 0.12, 0.4, p.z + 0.35)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwhDew(on root: SCNNode) {
        if root.childNode(withName: "htRwhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.reedWhisperDew(index: i)
            d.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.08, 0.18, p.z + 0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRwhGrass(on root: SCNNode) {
        if root.childNode(withName: "htRwhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.reedWhisperGrass(index: i)
            g.position = SCNVector3(p.x + 0.8 + Float(i) * 0.1, 0.34, p.z + 0.15)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRwhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRwhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.reedWhisperButterfly(index: i)
            b.position = SCNVector3(p.x + 1.05 + Float(i) * 0.2, 0.46, p.z + 0.4)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRwhStone(on root: SCNNode) {
        if root.childNode(withName: "htRwhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.reedWhisperStone(index: i)
            st.position = SCNVector3(p.x + 0.75 + Float(i) * 0.18, 0.05, p.z + 0.4)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRwhSoil(on root: SCNNode) {
        if root.childNode(withName: "htRwhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.reedWhisperSoil()
        so.position = SCNVector3(p.x + 1.05, 0.03, p.z + 0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addRwhCloth(on root: SCNNode) {
        if root.childNode(withName: "htRwhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.reedWhisperCloth()
        c.position = SCNVector3(p.x + 1.05, 0.04, p.z + 0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addRwhBase(on root: SCNNode) {
        if root.childNode(withName: "htRwhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.reedWhisperBase()
        b.position = SCNVector3(p.x + 1.05, 0.01, p.z + 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addRwhShadow(on root: SCNNode) {
        if root.childNode(withName: "htRwhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRwhShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.reedWhisperShadow()
        sh.position = SCNVector3(p.x + 1.05, 0.005, p.z + 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishReedWhisperMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
