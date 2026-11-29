import SceneKit
import UIKit

/// Soft HT SoftSandingScreenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandingScreenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIXBlooms(on: root)
        addDIXStems(on: root)
        addDIXLeaves(on: root)
        addDIXBees(on: root)
        addDIXDew(on: root)
        addDIXGrass(on: root)
        addDIXButterfly(on: root)
        addDIXStone(on: root)
        addDIXSoil(on: root)
        addDIXCloth(on: root)
        addDIXBase(on: root)
        addDIXShadow(on: root)
        polishSoftSandingScreenMossCrestMaterials(on: root)
    }

    private static func addDIXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandingScreenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIXStems(on root: SCNNode) {
        if root.childNode(withName: "htDIXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandingScreenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandingScreenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIXBees(on root: SCNNode) {
        if root.childNode(withName: "htDIXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandingScreenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIXDew(on root: SCNNode) {
        if root.childNode(withName: "htDIXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandingScreenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIXGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandingScreenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandingScreenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIXStone(on root: SCNNode) {
        if root.childNode(withName: "htDIXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandingScreenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIXSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingScreenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIXCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingScreenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIXBase(on root: SCNNode) {
        if root.childNode(withName: "htDIXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingScreenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIXShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSandingScreenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandingScreenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
