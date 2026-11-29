import SceneKit
import UIKit

/// Soft HT SoftOscillatorSprinklerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOscillatorSprinklerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMYBlooms(on: root)
        addDMYStems(on: root)
        addDMYLeaves(on: root)
        addDMYBees(on: root)
        addDMYDew(on: root)
        addDMYGrass(on: root)
        addDMYButterfly(on: root)
        addDMYStone(on: root)
        addDMYSoil(on: root)
        addDMYCloth(on: root)
        addDMYBase(on: root)
        addDMYShadow(on: root)
        polishSoftOscillatorSprinklerMossCrestMaterials(on: root)
    }

    private static func addDMYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOscillatorSprinklerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMYStems(on root: SCNNode) {
        if root.childNode(withName: "htDMYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOscillatorSprinklerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOscillatorSprinklerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMYBees(on root: SCNNode) {
        if root.childNode(withName: "htDMYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOscillatorSprinklerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMYDew(on root: SCNNode) {
        if root.childNode(withName: "htDMYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOscillatorSprinklerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOscillatorSprinklerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOscillatorSprinklerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMYStone(on root: SCNNode) {
        if root.childNode(withName: "htDMYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOscillatorSprinklerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOscillatorSprinklerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOscillatorSprinklerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMYBase(on root: SCNNode) {
        if root.childNode(withName: "htDMYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOscillatorSprinklerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOscillatorSprinklerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOscillatorSprinklerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
