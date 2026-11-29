import SceneKit
import UIKit

/// Soft HT SoftMaypoleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaypoleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDnfBlooms(on: root)
        addDnfStems(on: root)
        addDnfLeaves(on: root)
        addDnfBees(on: root)
        addDnfDew(on: root)
        addDnfGrass(on: root)
        addDnfButterfly(on: root)
        addDnfStone(on: root)
        addDnfSoil(on: root)
        addDnfCloth(on: root)
        addDnfBase(on: root)
        addDnfShadow(on: root)
        polishSoftMaypoleMossCrestMaterials(on: root)
    }

    private static func addDnfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDnfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaypoleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnfStems(on root: SCNNode) {
        if root.childNode(withName: "htDnfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaypoleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDnfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaypoleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDnfBees(on root: SCNNode) {
        if root.childNode(withName: "htDnfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaypoleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnfDew(on root: SCNNode) {
        if root.childNode(withName: "htDnfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaypoleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDnfGrass(on root: SCNNode) {
        if root.childNode(withName: "htDnfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaypoleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDnfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDnfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaypoleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnfStone(on root: SCNNode) {
        if root.childNode(withName: "htDnfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaypoleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnfSoil(on root: SCNNode) {
        if root.childNode(withName: "htDnfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaypoleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnfCloth(on root: SCNNode) {
        if root.childNode(withName: "htDnfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaypoleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnfBase(on root: SCNNode) {
        if root.childNode(withName: "htDnfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaypoleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnfShadow(on root: SCNNode) {
        if root.childNode(withName: "htDnfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnfShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softMaypoleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaypoleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
