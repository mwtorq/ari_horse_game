import SceneKit
import UIKit

/// Soft HT SoftBarnLoftBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnLoftBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNXBlooms(on: root)
        addGNXStems(on: root)
        addGNXLeaves(on: root)
        addGNXBees(on: root)
        addGNXDew(on: root)
        addGNXGrass(on: root)
        addGNXButterfly(on: root)
        addGNXStone(on: root)
        addGNXSoil(on: root)
        addGNXCloth(on: root)
        addGNXBase(on: root)
        addGNXShadow(on: root)
        polishSoftBarnLoftBarnMossCrestMaterials(on: root)
    }

    private static func addGNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnLoftBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNXStems(on root: SCNNode) {
        if root.childNode(withName: "htGNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnLoftBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnLoftBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNXBees(on root: SCNNode) {
        if root.childNode(withName: "htGNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnLoftBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNXDew(on root: SCNNode) {
        if root.childNode(withName: "htGNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnLoftBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnLoftBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnLoftBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNXStone(on root: SCNNode) {
        if root.childNode(withName: "htGNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnLoftBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnLoftBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnLoftBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNXBase(on root: SCNNode) {
        if root.childNode(withName: "htGNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnLoftBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBarnLoftBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnLoftBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
