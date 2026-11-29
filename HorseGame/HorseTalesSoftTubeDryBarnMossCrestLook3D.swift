import SceneKit
import UIKit

/// Soft HT SoftTubeDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRXBlooms(on: root)
        addJRXStems(on: root)
        addJRXLeaves(on: root)
        addJRXBees(on: root)
        addJRXDew(on: root)
        addJRXGrass(on: root)
        addJRXButterfly(on: root)
        addJRXStone(on: root)
        addJRXSoil(on: root)
        addJRXCloth(on: root)
        addJRXBase(on: root)
        addJRXShadow(on: root)
        polishSoftTubeDryBarnMossCrestMaterials(on: root)
    }

    private static func addJRXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRXStems(on root: SCNNode) {
        if root.childNode(withName: "htJRXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRXBees(on root: SCNNode) {
        if root.childNode(withName: "htJRXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRXDew(on root: SCNNode) {
        if root.childNode(withName: "htJRXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRXGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRXStone(on root: SCNNode) {
        if root.childNode(withName: "htJRXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRXSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRXCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRXBase(on root: SCNNode) {
        if root.childNode(withName: "htJRXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRXShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
