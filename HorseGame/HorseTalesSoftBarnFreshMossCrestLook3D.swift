import SceneKit
import UIKit

/// Soft HT SoftBarnFreshMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnFreshMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFXBlooms(on: root)
        addBFXStems(on: root)
        addBFXLeaves(on: root)
        addBFXBees(on: root)
        addBFXDew(on: root)
        addBFXGrass(on: root)
        addBFXButterfly(on: root)
        addBFXStone(on: root)
        addBFXSoil(on: root)
        addBFXCloth(on: root)
        addBFXBase(on: root)
        addBFXShadow(on: root)
        polishSoftBarnFreshMossCrestMaterials(on: root)
    }

    private static func addBFXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnFreshMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFXStems(on root: SCNNode) {
        if root.childNode(withName: "htBFXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnFreshMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnFreshMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFXBees(on root: SCNNode) {
        if root.childNode(withName: "htBFXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnFreshMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFXDew(on root: SCNNode) {
        if root.childNode(withName: "htBFXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnFreshMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFXGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnFreshMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnFreshMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFXStone(on root: SCNNode) {
        if root.childNode(withName: "htBFXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnFreshMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFXSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFreshMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFXCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFreshMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFXBase(on root: SCNNode) {
        if root.childNode(withName: "htBFXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFreshMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFXShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFXShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnFreshMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnFreshMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
