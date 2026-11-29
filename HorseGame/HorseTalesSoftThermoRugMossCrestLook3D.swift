import SceneKit
import UIKit

/// Soft HT SoftThermoRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermoRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTTBlooms(on: root)
        addBTTStems(on: root)
        addBTTLeaves(on: root)
        addBTTBees(on: root)
        addBTTDew(on: root)
        addBTTGrass(on: root)
        addBTTButterfly(on: root)
        addBTTStone(on: root)
        addBTTSoil(on: root)
        addBTTCloth(on: root)
        addBTTBase(on: root)
        addBTTShadow(on: root)
        polishSoftThermoRugMossCrestMaterials(on: root)
    }

    private static func addBTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermoRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTTStems(on root: SCNNode) {
        if root.childNode(withName: "htBTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermoRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermoRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTTBees(on root: SCNNode) {
        if root.childNode(withName: "htBTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermoRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTTDew(on root: SCNNode) {
        if root.childNode(withName: "htBTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermoRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermoRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermoRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTTStone(on root: SCNNode) {
        if root.childNode(withName: "htBTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermoRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThermoRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThermoRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTTBase(on root: SCNNode) {
        if root.childNode(withName: "htBTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThermoRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTTShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softThermoRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermoRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
