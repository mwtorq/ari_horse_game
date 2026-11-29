import SceneKit
import UIKit

/// Soft HT SoftBandHeaterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandHeaterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addERKBlooms(on: root)
        addERKStems(on: root)
        addERKLeaves(on: root)
        addERKBees(on: root)
        addERKDew(on: root)
        addERKGrass(on: root)
        addERKButterfly(on: root)
        addERKStone(on: root)
        addERKSoil(on: root)
        addERKCloth(on: root)
        addERKBase(on: root)
        addERKShadow(on: root)
        polishSoftBandHeaterMossCrestMaterials(on: root)
    }

    private static func addERKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htERKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandHeaterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERKStems(on root: SCNNode) {
        if root.childNode(withName: "htERKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandHeaterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htERKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandHeaterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addERKBees(on root: SCNNode) {
        if root.childNode(withName: "htERKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandHeaterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERKDew(on root: SCNNode) {
        if root.childNode(withName: "htERKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandHeaterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addERKGrass(on root: SCNNode) {
        if root.childNode(withName: "htERKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandHeaterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addERKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htERKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandHeaterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addERKStone(on root: SCNNode) {
        if root.childNode(withName: "htERKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandHeaterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addERKSoil(on root: SCNNode) {
        if root.childNode(withName: "htERKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandHeaterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERKCloth(on root: SCNNode) {
        if root.childNode(withName: "htERKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandHeaterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERKBase(on root: SCNNode) {
        if root.childNode(withName: "htERKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandHeaterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addERKShadow(on root: SCNNode) {
        if root.childNode(withName: "htERKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htERKShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBandHeaterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandHeaterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
