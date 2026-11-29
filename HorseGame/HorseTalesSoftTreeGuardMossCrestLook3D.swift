import SceneKit
import UIKit

/// Soft HT SoftTreeGuardMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeGuardMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNYBlooms(on: root)
        addDNYStems(on: root)
        addDNYLeaves(on: root)
        addDNYBees(on: root)
        addDNYDew(on: root)
        addDNYGrass(on: root)
        addDNYButterfly(on: root)
        addDNYStone(on: root)
        addDNYSoil(on: root)
        addDNYCloth(on: root)
        addDNYBase(on: root)
        addDNYShadow(on: root)
        polishSoftTreeGuardMossCrestMaterials(on: root)
    }

    private static func addDNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeGuardMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNYStems(on root: SCNNode) {
        if root.childNode(withName: "htDNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeGuardMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeGuardMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNYBees(on root: SCNNode) {
        if root.childNode(withName: "htDNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeGuardMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNYDew(on root: SCNNode) {
        if root.childNode(withName: "htDNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeGuardMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeGuardMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeGuardMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNYStone(on root: SCNNode) {
        if root.childNode(withName: "htDNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeGuardMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeGuardMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeGuardMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNYBase(on root: SCNNode) {
        if root.childNode(withName: "htDNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeGuardMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNYShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeGuardMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeGuardMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
