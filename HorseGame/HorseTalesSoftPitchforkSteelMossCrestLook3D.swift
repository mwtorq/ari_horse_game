import SceneKit
import UIKit

/// Soft HT SoftPitchforkSteelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPitchforkSteelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDLXBlooms(on: root)
        addDLXStems(on: root)
        addDLXLeaves(on: root)
        addDLXBees(on: root)
        addDLXDew(on: root)
        addDLXGrass(on: root)
        addDLXButterfly(on: root)
        addDLXStone(on: root)
        addDLXSoil(on: root)
        addDLXCloth(on: root)
        addDLXBase(on: root)
        addDLXShadow(on: root)
        polishSoftPitchforkSteelMossCrestMaterials(on: root)
    }

    private static func addDLXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDLXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPitchforkSteelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLXStems(on root: SCNNode) {
        if root.childNode(withName: "htDLXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPitchforkSteelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDLXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPitchforkSteelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDLXBees(on root: SCNNode) {
        if root.childNode(withName: "htDLXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPitchforkSteelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLXDew(on root: SCNNode) {
        if root.childNode(withName: "htDLXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPitchforkSteelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDLXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDLXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPitchforkSteelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDLXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDLXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPitchforkSteelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDLXStone(on root: SCNNode) {
        if root.childNode(withName: "htDLXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPitchforkSteelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDLXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDLXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPitchforkSteelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDLXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPitchforkSteelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLXBase(on root: SCNNode) {
        if root.childNode(withName: "htDLXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPitchforkSteelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDLXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDLXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDLXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPitchforkSteelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPitchforkSteelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
