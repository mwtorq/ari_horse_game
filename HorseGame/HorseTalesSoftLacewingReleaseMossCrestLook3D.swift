import SceneKit
import UIKit

/// Soft HT SoftLacewingReleaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLacewingReleaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDRNBlooms(on: root)
        addDRNStems(on: root)
        addDRNLeaves(on: root)
        addDRNBees(on: root)
        addDRNDew(on: root)
        addDRNGrass(on: root)
        addDRNButterfly(on: root)
        addDRNStone(on: root)
        addDRNSoil(on: root)
        addDRNCloth(on: root)
        addDRNBase(on: root)
        addDRNShadow(on: root)
        polishSoftLacewingReleaseMossCrestMaterials(on: root)
    }

    private static func addDRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLacewingReleaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRNStems(on root: SCNNode) {
        if root.childNode(withName: "htDRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLacewingReleaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLacewingReleaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDRNBees(on root: SCNNode) {
        if root.childNode(withName: "htDRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLacewingReleaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRNDew(on root: SCNNode) {
        if root.childNode(withName: "htDRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLacewingReleaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htDRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLacewingReleaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLacewingReleaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDRNStone(on root: SCNNode) {
        if root.childNode(withName: "htDRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLacewingReleaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htDRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLacewingReleaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htDRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLacewingReleaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRNBase(on root: SCNNode) {
        if root.childNode(withName: "htDRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLacewingReleaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htDRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLacewingReleaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLacewingReleaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
