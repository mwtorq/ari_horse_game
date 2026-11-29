import SceneKit
import UIKit

/// Soft HT SoftHybridHoseAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHybridHoseAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENXBlooms(on: root)
        addENXStems(on: root)
        addENXLeaves(on: root)
        addENXBees(on: root)
        addENXDew(on: root)
        addENXGrass(on: root)
        addENXButterfly(on: root)
        addENXStone(on: root)
        addENXSoil(on: root)
        addENXCloth(on: root)
        addENXBase(on: root)
        addENXShadow(on: root)
        polishSoftHybridHoseAirMossCrestMaterials(on: root)
    }

    private static func addENXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHybridHoseAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENXStems(on root: SCNNode) {
        if root.childNode(withName: "htENXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHybridHoseAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htENXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHybridHoseAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENXBees(on root: SCNNode) {
        if root.childNode(withName: "htENXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHybridHoseAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENXDew(on root: SCNNode) {
        if root.childNode(withName: "htENXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHybridHoseAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENXGrass(on root: SCNNode) {
        if root.childNode(withName: "htENXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHybridHoseAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHybridHoseAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENXStone(on root: SCNNode) {
        if root.childNode(withName: "htENXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHybridHoseAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENXSoil(on root: SCNNode) {
        if root.childNode(withName: "htENXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHybridHoseAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENXCloth(on root: SCNNode) {
        if root.childNode(withName: "htENXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHybridHoseAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENXBase(on root: SCNNode) {
        if root.childNode(withName: "htENXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHybridHoseAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENXShadow(on root: SCNNode) {
        if root.childNode(withName: "htENXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHybridHoseAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHybridHoseAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
