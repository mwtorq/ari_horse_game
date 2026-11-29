import SceneKit
import UIKit

/// Soft HT SoftBluebirdNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBluebirdNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRXBlooms(on: root)
        addDRXStems(on: root)
        addDRXLeaves(on: root)
        addDRXBees(on: root)
        addDRXDew(on: root)
        addDRXGrass(on: root)
        addDRXButterfly(on: root)
        addDRXStone(on: root)
        addDRXSoil(on: root)
        addDRXCloth(on: root)
        addDRXBase(on: root)
        addDRXShadow(on: root)
        polishSoftBluebirdNestMossCrestMaterials(on: root)
    }

    private static func addDRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBluebirdNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRXStems(on root: SCNNode) {
        if root.childNode(withName: "htDRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBluebirdNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBluebirdNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRXBees(on root: SCNNode) {
        if root.childNode(withName: "htDRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBluebirdNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRXDew(on root: SCNNode) {
        if root.childNode(withName: "htDRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBluebirdNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBluebirdNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBluebirdNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRXStone(on root: SCNNode) {
        if root.childNode(withName: "htDRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBluebirdNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluebirdNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluebirdNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRXBase(on root: SCNNode) {
        if root.childNode(withName: "htDRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluebirdNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBluebirdNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBluebirdNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
