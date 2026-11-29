import SceneKit
import UIKit

/// Soft HT SoftAustrianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAustrianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRXBlooms(on: root)
        addBRXStems(on: root)
        addBRXLeaves(on: root)
        addBRXBees(on: root)
        addBRXDew(on: root)
        addBRXGrass(on: root)
        addBRXButterfly(on: root)
        addBRXStone(on: root)
        addBRXSoil(on: root)
        addBRXCloth(on: root)
        addBRXBase(on: root)
        addBRXShadow(on: root)
        polishSoftAustrianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softAustrianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRXStems(on root: SCNNode) {
        if root.childNode(withName: "htBRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softAustrianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softAustrianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRXBees(on root: SCNNode) {
        if root.childNode(withName: "htBRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softAustrianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRXDew(on root: SCNNode) {
        if root.childNode(withName: "htBRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softAustrianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softAustrianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softAustrianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRXStone(on root: SCNNode) {
        if root.childNode(withName: "htBRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softAustrianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAustrianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAustrianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRXBase(on root: SCNNode) {
        if root.childNode(withName: "htBRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAustrianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softAustrianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAustrianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
